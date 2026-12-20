// HDLBits: 2-to-1 bus multiplexer
// Section: 03_circuits/01_combinational_logic/02_multiplexers
// Author: Rohtak Patwardhan 

module top_module( 
    input [99:0] a, b,
    input sel,
    output [99:0] out );

    assign out = (sel == 1'b0) ? a : b; 

endmodule
