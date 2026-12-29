// HDLBits: Minimum SOP and POS
// Section: 03_circuits/01_combinational_logic/04_karnaugh_map_to_circuit
// Author: Rohtak Patwardhan 

module top_module (
    input a,
    input b,
    input c,
    input d,
    output out_sop,
    output out_pos
); 

    // SoP implementation strategy
    // look when the inputs a,b,c,d produce outputs 1 and then group them into largest groups with size 2^n
    // can wrap corners btw, and can overlap on DONT CARES
    // then use these minterms to produce the output 

    wire int1_sop = c & d; 
    wire int2_sop = ~a & ~b & c;
    assign out_sop = int1_sop | int2_sop;     

    // product of sums implementation strategy
    // look when the inputs a,b,c,d produce outputs 0 and then group them into largest groups with size 2^n
    // can wrap corners btw, and can overlap on DONT CARES
    // then use these maxterms to produce the output 

    wire int1_pos = c; 
    wire int2_pos = ~a | b; 
    wire int3_pos = ~b | d; 
    assign out_pos = int1_pos & int2_pos & int3_pos;

endmodule
