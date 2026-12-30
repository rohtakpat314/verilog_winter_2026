// HDLBits: DFF+gate
// Section: 03_circuits/02_sequential_logic/01_latches_and_flip_flops
// Author: Rohtak Patwardhan 

module top_module (
    input clk,
    input in, 
    output out);

    always @(posedge clk) out <= out ^ in; 

endmodule

