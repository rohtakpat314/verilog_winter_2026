// HDLBits: XNOR gate
// Section: 02_verilog_language/01_basics
// Author: Rohtak Patwardhan

module top_module( 
    input a, 
    input b, 
    output out );

    assign out = ~a ^ b; 
     
endmodule
