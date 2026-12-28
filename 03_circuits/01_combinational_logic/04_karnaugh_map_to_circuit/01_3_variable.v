// HDLBits: 3-variable
// Section: 03_circuits/01_combinational_logic/04_karnaugh_map_to_circuit
// Author: Rohtak Patwardhan 

module top_module( 
    input a, b, c,
    output out 
); 

    assign out = a | b | c; // pos simplification

endmodule