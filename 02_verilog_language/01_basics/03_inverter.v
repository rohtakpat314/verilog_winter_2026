// HDLBits: Inverter
// Section: 02_verilog_language/01_basics
// Author: Rohtak Patwardhan

module top_module( input in, output out );

    assign out = ~in; 

endmodule


/* alternatively can do the logical not (!) because it's one bit 
 *
 * module top_module (input in, output out);
 *
 * assign out = !in;
 *
 * endmodule
 *
 */
 