// HDLBits: K-map implemented with a multiplexer
// Section: 03_circuits/01_combinational_logic/04_karnaugh_map_to_circuit
// Author: Rohtak Patwardhan 

module top_module (
    input c,
    input d,
    output [3:0] mux_in
); 


    /* for this section, analyze when a,b (sel) equals a specific combo like 01 
     * 
     * then, look independently into cd and analyze the column and see what inputs of c,d 
     * produce a 1'b1 and create a boolean expression for that
     * 
     * finally, just assign that all to the mux_in vector inputs corresponding to diagram
     */

    assign mux_in[0] = c | d; 
    assign mux_in[1] = 1'b0; 
    assign mux_in[2] = ~d; 
    assign mux_in[3] = c & d; 

endmodule
