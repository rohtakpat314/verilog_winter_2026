// HDLBits: D flip-flops
// Section: 03_circuits/02_sequential_logic/01_latches_and_flip_flops
// Author: Rohtak Patwardhan

module top_module (
    input clk,
    input [7:0] d,
    output reg [7:0] q
);

    always @(posedge clk) q <= d;

endmodule
