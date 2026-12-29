// HDLBits: Karnaugh map
// Section: 03_circuits/01_combinational_logic/04_karnaugh_map_to_circuit
// Author: Rohtak Patwardhan 

module top_module (
    input [4:1] x,
    output f
); 

    assign f = (~x[2] & ~x[4]) | (x[3] & ~x[1]) | (x[3] & x[4] & x[2]);

endmodule
