`timescale 1ns/1ps

// Self-checking testbench for the overlapping Mealy "010" detector.
// Inputs are driven on negedge; data_out is checked against a reference
// model on each posedge, while the Mealy output is stable.
module tb_top_module;
    reg  clk;
    reg  rst_n;
    reg  data_in;
    wire data_out;

    top_module dut (
        .clk      (clk),
        .rst_n    (rst_n),
        .data_in  (data_in),
        .data_out (data_out)
    );

    always #5 clk = ~clk;

    // ---------------- Reference model ----------------
    // hist holds the last two accepted bits; a match is hist == 01 and data_in == 0.
    reg [1:0] hist;
    wire      expected = (hist == 2'b01) && (data_in == 1'b0);

    always @(posedge clk or negedge rst_n)
        if (!rst_n) hist <= 2'b11;              // anything that isn't "01"
        else        hist <= {hist[0], data_in};

    // ---------------- Checker ----------------
    integer errors     = 0;
    integer detections = 0;
    integer cycles     = 0;

    always @(posedge clk) if (rst_n) begin
        cycles = cycles + 1;
        if (expected) detections = detections + 1;
        if (data_out !== expected) begin
            $display("FAIL t=%0t: data_in=%b hist=%b expected=%b got=%b",
                     $time, data_in, hist, expected, data_out);
            errors = errors + 1;
        end
    end

    // ---------------- Helper tasks ----------------
    task drive_bit(input bit_val);
        begin
            @(negedge clk);
            data_in = bit_val;
        end
    endtask

    // Drive the lowest n bits of 'bits', MSB first (so 5'b01010 drives 0,1,0,1,0).
    task drive_seq(input [31:0] bits, input integer n);
        integer i;
        begin
            for (i = n - 1; i >= 0; i = i - 1)
                drive_bit(bits[i]);
        end
    endtask

    // Asserts reset away from clock edges, holding data_in at 'hold', and checks
    // the output is 0 during it.
    task apply_reset(input hold);
        begin
            @(negedge clk);
            rst_n   = 1'b0;
            data_in = hold;
            #1;
            if (data_out !== 1'b0) begin
                $display("FAIL t=%0t: data_out=%b during reset", $time, data_out);
                errors = errors + 1;
            end
            @(negedge clk);
            #2 rst_n = 1'b1;
        end
    endtask

    // Runs a directed sequence from reset and checks how many matches it produced.
    task run_case(input [8*24-1:0] name, input [31:0] bits, input integer n,
                  input integer want);
        integer start;
        begin
            apply_reset(1'b1);
            start = detections;
            drive_seq(bits, n);
            @(posedge clk); #1;                 // let the last bit be checked
            if (detections - start !== want) begin
                $display("FAIL %0s: expected %0d detections, got %0d",
                         name, want, detections - start);
                errors = errors + 1;
            end else
                $display("ok   %0s (%0d detections)", name, want);
        end
    endtask

    // ---------------- Stimulus ----------------
    integer k;
    initial begin
        $dumpfile("mealy_010.vcd");
        $dumpvars(0, tb_top_module);

        clk = 1'b0; rst_n = 1'b0; data_in = 1'b1;
        #12 rst_n = 1'b1;

        run_case("overlap 01010",     5'b01010,      5, 2);
        run_case("non-match 0110",    4'b0110,       4, 0);
        run_case("repeated 0: 0010",  4'b0010,       4, 1);
        run_case("leading 1s 111010", 6'b111010,     6, 1);
        run_case("chain 0101010",     7'b0101010,    7, 3);
        run_case("no 0 then 1: 0001", 4'b0001,       4, 0);
        run_case("0100010",           7'b0100010,    7, 2);

        // Reset in the middle of a pattern: after "01", reset while holding
        // data_in=0. Without a working async reset, SAW_01 + 0 would pulse
        // during reset and produce a stale match afterwards.
        apply_reset(1'b1);
        drive_seq(2'b01, 2);
        apply_reset(1'b0);
        begin : mid_reset
            integer start;
            start = detections;
            drive_bit(1'b0);
            @(posedge clk); #1;
            if (detections != start) begin
                $display("FAIL mid-stream reset: stale match after reset");
                errors = errors + 1;
            end else
                $display("ok   mid-stream reset");
        end

        // Random stream: the reference model checks every cycle.
        apply_reset(1'b1);
        for (k = 0; k < 1000; k = k + 1)
            drive_bit($random);
        @(posedge clk); #1;
        $display("ok   random stream (1000 bits)");

        $display("----------------------------------------");
        $display("%0d cycles checked, %0d detections", cycles, detections);
        if (errors == 0) $display("PASS");
        else             $display("FAILED with %0d errors", errors);
        $finish;
    end
endmodule
