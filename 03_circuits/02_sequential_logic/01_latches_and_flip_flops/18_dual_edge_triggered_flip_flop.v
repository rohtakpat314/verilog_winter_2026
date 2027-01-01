// HDLBits: Dual-edge triggered flip-flop
// Section: 03_circuits/02_sequential_logic/01_latches_and_flip_flops
// Author: Rohtak Patwardhan 

module top_module (
    input clk,
    input d,
    output q
);
    reg p, n; 

    always @(posedge clk)
        p <= d;

    always @(negedge clk)
        n <= d;

    assign q = clk ? p : n;
endmodule