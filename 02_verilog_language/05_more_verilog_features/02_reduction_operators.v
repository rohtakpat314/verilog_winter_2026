// HDLBits: Reduction operators
// Section: 02_verilog_language/05_more_verilog_features
// Author: Rohtak Patwardhan 

module top_module(
    input [7:0] in, 
    output parity 
);

    assign parity = ^in; // whatever # of 1's produce a 0 --> parity 

// even parity: if there are an even amnt of 1s, parity bit = 0 --> else, parity = 1 (odd # of 1's)
// method: XOR gate 

// odd parity: if there are an odd amnt of 1s, parity bit = 0  --> else, parity = 1 (even # of 1's)
// method: XNOR gate

endmodule 