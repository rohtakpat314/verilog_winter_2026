// HDLBits: DFF
// Section: 03_circuits/02_sequential_logic/01_latches_and_flip_flops
// Author: Rohtak Patwardhan 

module top_module (
    input clk,
    input d, 
    input ar,   // asynchronous reset
    output q);

    always @(posedge clk or posedge ar) begin 
        if (ar) q <= '0; 
        else q <= d; 
    end

endmodule
