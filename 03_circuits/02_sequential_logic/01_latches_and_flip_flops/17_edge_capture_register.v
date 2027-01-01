// HDLBits: Edge capture register
// Section: 03_circuits/02_sequential_logic/01_latches_and_flip_flops
// Author: Rohtak Patwardhan 

module top_module( 
    input clk, reset,
    input [31:0] in, 
    output [31:0] out
);

    reg [31:0] in_intermediate; 

    always @(posedge clk) begin
        if (reset) out <= '0; 
        else  out <= out | ~in & in_intermediate;
        in_intermediate <= in;
    end

endmodule