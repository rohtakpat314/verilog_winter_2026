// HDLBits: Combinational for-loop: Vector reversal 2
// Section: 02_verilog_language/05_more_verilog_features
// Author: Rohtak Patwardhan 

module top_module( 
    input [99:0] in, 
    output [99:0] out
);

    localparam index = 99;
    integer i; 

    always @(*) begin 
        for(i = 0; i < 100; i = i+1) begin 
            out[i] = in[index-i];
        end
    end 
endmodule 