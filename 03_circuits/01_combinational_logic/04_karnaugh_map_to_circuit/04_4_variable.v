// HDLBits: 4-variable
// Section: 03_circuits/01_combinational_logic/04_karnaugh_map_to_circuit
// Author: Rohtak Patwardhan 

module top_module(
    input a, b, c, d, 
    output out 
); 

    wire int1, int2, int3, int4, int5, int6, int7, int8; 

    assign int1 = ~a & b & ~c & ~d; 
    assign int2 = a & ~b & ~c & ~d; 
    assign int3 = ~a & ~b & ~c & d; 
    assign int4 = a & b & ~c & d; 
    assign int5 = ~a & b & c & d; 
    assign int6 = a & ~b & c & d; 
    assign int7 = ~a & ~b & c & ~d; 
    assign int8 = a & b & c & ~d; 

    assign out = int1 | int2 | int3 | int4 | int5 | int6 | int7 | int8; // didn't simplify lol 

endmodule


// could've done assign out = a ^ b ^ c ^ d; (checkerboard trick)

