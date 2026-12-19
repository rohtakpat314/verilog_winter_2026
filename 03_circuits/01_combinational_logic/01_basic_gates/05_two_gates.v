// HDLBits: Two gates
// Section: 03_circuits/01_combinational_logic/01_basic_gates
// Author: Rohtak Patwardhan 

module top_module(
    input in1, 
    input in2, 
    input in3, 
    output out
); 

    wire xnor_in1_in2 = ~in1 ^ in2; 

    assign out = xnor_in1_in2 ^ in3; 

endmodule