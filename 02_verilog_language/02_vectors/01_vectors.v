// HDLBits: Vectors
// Section: 02_verilog_language/02_vectors
// Author; Rohtak Patwardhan 

`default_nettype none 

module top_module(
    input wire [2:0] vec, 
    output wire o2,
    output wire o1,
    output wire o0,
    output wire [2:0] outv
);

    assign outv = vec; 
    assign o2 = vec[2];
    assign o1 = vec[1];
    assign o0 = vec[0]; 

endmodule