// HDLBits: Four wires
// Section: 02_verilog_language/01_basics
// Author: Rohtak Patwardhan

module top_module( 
    input a,b,c,
    output w,x,y,z );

    assign x = b; 
    assign y = b; 
    assign w = a; 
    assign z = c; 
    
endmodule