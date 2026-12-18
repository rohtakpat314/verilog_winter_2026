// HDLBits: Adder 1
// Section: 02_verilog_language/03_modules_hierarchys
// Author: Rohtak Patwardhan

module top_module(
    input [31:0] a,
    input [31:0] b, 
    output [31:0] sum
);

    wire cout, cout2; 

    add16 a1(a[15:0], b[15:0], 1'b0, sum[15:0], cout);
    add16 a2(a[31:16], b[31:16], cout, sum[31:16], cout2);

endmodule

