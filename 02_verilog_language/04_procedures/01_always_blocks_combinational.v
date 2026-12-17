// HDLBits: Always blocks (combinational)
// Section: 02_verilog_language/04_procedures
// Author: Rohtak Patwardhan 

module top_module(
    input a, 
    input b,
    output wire out_assign,
    output reg out_alwaysblock
);

    always @(*) begin
        out_alwaysblock = a & b; 
    end

    assign out_assign = a & b; 

endmodule
