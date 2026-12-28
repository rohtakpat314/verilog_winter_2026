// HDLBits: 4-variable
// Section: 03_circuits/01_combinational_logic/04_karnaugh_map_to_circuit
// Author: Rohtak Patwardhan 

module top_module( 
    input a, b, c, d, 
    output out
); 

    assign out = a | (~b & c); // since it has "d" on map just assign d the value it has on the k-map and it makes SOP super easy

endmodule