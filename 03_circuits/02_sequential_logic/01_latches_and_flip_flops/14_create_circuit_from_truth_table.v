// HDLBits: Create circuit from truth table
// Section: 03_circuits/02_sequential_logic/01_latches_and_flip_flops
// Author: Rohtak Patwardhan 

module top_module (
    input clk,
    input j,
    input k,
    output reg Q); 

    always @(posedge clk) begin // can write as case too 
        if (j == 1'b0 && k == 1'b0) Q <= Q; 
        if (j == 1'b1 && k == 1'b0) Q <= 1'b1; 
        if (j == 1'b1 && k == 1'b1) Q <= ~Q; 
        if (j == 1'b0 && k == 1'b1) Q <= 1'b0; 
    end 

endmodule
