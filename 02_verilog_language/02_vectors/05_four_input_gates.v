// HDLBits: Four-input gates
// Section: 02_verilog_language/02_vectors
// Author: Rohtak Patwardhan 

module top_module( 
    input [3:0] in,
    output out_and, 
    output out_or, 
    output out_xor
);

    assign out_and = &in; 
    assign out_or = |in;
    assign out_xor = ^in; 

endmodule