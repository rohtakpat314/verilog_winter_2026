// HDLBits: Mux and DFF
// Section: 03_circuits/02_sequential_logic/01_latches_and_flip_flops
// Author: Rohtak Patwardhan 

module top_module (
	input clk,
	input L,
	input r_in,
	input q_in,
	output reg Q);

    always @(posedge clk) Q <= (L == 1'b0) ? q_in : r_in; 

endmodule
