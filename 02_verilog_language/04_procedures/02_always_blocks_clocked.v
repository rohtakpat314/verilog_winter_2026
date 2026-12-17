// HDLBits: Always blocks (clocked)
// Section: 02_verilog_language/04_procedures
// Author: Rohtak Patwardhan 

module top_module(
    input clk,
    input a,
    input b,
    output reg out_always_comb,
    output reg out_always_ff, 
    output wire out_assign 
);

    assign out_assign =  a ^ b;

    always @(*) begin
        out_always_comb = a ^ b;
    end

    always @(posedge clk) begin
        out_always_ff <= a ^ b; // use non-blocking assignment 
    end
        
endmodule