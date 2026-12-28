// HDLBits: 4-variable
// Section: 03_circuits/01_combinational_logic/04_karnaugh_map_to_circuit
// Author: Rohtak Patwardhan 

module top_module(
    input a,b,c,d,
    output out 
); 

    wire int1, int2, int3, int4, int5; 

    assign int1 = ~a & ~d; 
    assign int2 = ~a & ~b & ~c; 
    assign int3 = ~a & b & c; 
    assign int4 = a & c & d;
    assign int5 = a & ~b & ~c; 

    assign out = int1 | int2 | int3 | int4 | int5; // note: can combine term 2 and 5 to produce ~b & ~c and i noticed this post-submission

endmodule