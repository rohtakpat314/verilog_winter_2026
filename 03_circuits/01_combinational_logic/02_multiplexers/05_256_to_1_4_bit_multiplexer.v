// HDLBits: 256-to-1 4-bit multiplexer
// Section: 03_circuits/01_combinational_logic/02_multiplexers
// Author: Rohtak Patwardhan 

module top_module( 
    input [1023:0] in, 
    input [7:0] sel, 
    output [3:0] out 
);

    assign out = in[sel*4 +: 4]; // indexed part-select

endmodule