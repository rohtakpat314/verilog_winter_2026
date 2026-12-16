// HDLBits: Vectors in more detail
// Section: 02_verilog_language/02_vectors
// Author: Rohtak Patwardhan

module top_module( 
    input wire [15:0] in, 
    output wire [7:0] out_lo,
    output wire [15:8] out_hi 
);

    assign out_hi = in[15:8];
    assign out_lo = in[7:0];

endmodule 