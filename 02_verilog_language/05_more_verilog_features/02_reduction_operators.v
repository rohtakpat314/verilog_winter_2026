// HDLBits: Reduction operators
// Section: 02_verilog_language/05_more_verilog_features
// Author: Rohtak Patwardhan 

module top_module(
    input [7:0] in, 
    output parity 
);

    assign parity = ^in; 
    
endmodule 