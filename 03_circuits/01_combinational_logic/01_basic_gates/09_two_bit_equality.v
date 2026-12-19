// HDLBits: Two-bit equality
// Section: 03_circuits/01_combinational_logic/01_basic_gates
// Author: Rohtak Patwardhan 

module top_module ( input [1:0] A, input [1:0] B, output z ); 

    always @(*) begin
        if (A == B) z = 1'b1; 
        else z = 1'b0;
    end


endmodule
   