// HDLBits: Priority encoder
// Section: 02_verilog_language/04_procedures
// Author: Rohtak Patwardhan 

module top_module (
    input [7:0] in,
    output reg [2:0] pos
);

    integer i; 

    always @(*) begin // for-loop suggested by Grad 
        pos = 3'b000; 

        for (i = 7; i >= 0; i = i - 1) begin // LSB wins for LSB-driven priority encoder
            if (in[i] == 1'b1) pos = i; 
        end
    end

endmodule 