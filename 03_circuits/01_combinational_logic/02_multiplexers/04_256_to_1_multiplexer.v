// HDLBits: 256-to-1 multiplexer
// Section: 03_circuits/01_combinational_logic/02_multiplexers
// Author: Rohtak Patwardhan 

module top_module( 
    input [255:0] in, 
    input [7:0] sel, 
    output [255:0] out
); 

    assign out = in[sel];

endmodule
