// HDLBits: Replication operator
// Section: 02_verilog_language/02_vectors
// Author: Rohtak Patwardhan 

module top_module( 
    input [7:0] in,
    output [31:0] out
);

    assign out = {{24{in[7]}}, in[7], in[6:0]};

endmodule