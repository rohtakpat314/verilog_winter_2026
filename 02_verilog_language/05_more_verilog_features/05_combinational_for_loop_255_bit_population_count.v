// HDLBits: Combinational for-loop: 255-bit population count
// Section: 02_verilog_language/05_more_verilog_features
// Author: Rohtak Patwardhan 

module top_module( 
    input [254:0] in,
    output [7:0] out
);

    integer i; 

    always @(*) begin 
        out = 0; 
        for (i = 0; i < 255; i = i+1) begin 
            case(in[i]) 
                1'b1: out = out + 1;
            endcase
        end 
    end


endmodule

