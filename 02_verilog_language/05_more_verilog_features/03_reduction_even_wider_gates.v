// HDLBits: Reduction: Even wider gates
// Section: 02_verilog_language/05_more_verilog_features
// Author: Rohtak Patwardhan 

module top_module( 
    input [99:0] in,
    output out_and,
    output out_or,
    output out_xor 
);

    assign out_and = &in; 
    assign out_or = |in; 
    assign out_xor = ^in; 
    
endmodule

