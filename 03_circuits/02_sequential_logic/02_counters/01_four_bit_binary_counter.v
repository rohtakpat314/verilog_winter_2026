// HDLBits: Four-bit binary counter
// Section: 03_circuits/02_sequential_logic/02_counters
// Author: Rohtak Patwardhan 

module top_module( 
    input clk, reset,
    output [3:0] q
);

    always @(posedge clk) begin 
        if (q < 4'b1111 && q >= 4'b0000) q <= q + 1;
        if (q == 4'b1111) q <= 4'b0; 
        if (reset) q <= 4'b0;
    end

endmodule
