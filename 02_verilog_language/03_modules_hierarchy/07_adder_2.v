// HDLBits: Adder 2
// Section: 02_verilog_language/03_modules_hierarchy
// Author: Rohtak Patwardhan

module top_module (
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);

    wire cout1, cout2; 

    add16 a1(a[15:0], b[15:0], 1'b0, sum[15:0], cout1);
    add16 a2(a[31:16], b[31:16], cout1, sum[31:16], cout2);

endmodule

module add1 ( input a, input b, input cin,   output sum, output cout );

    wire prop; 
    wire gen;

    assign prop = a ^ b; // if a or b are 1, then if Cin is 0 sum = 1, else sum = 0
    assign gen = a & b; // if a & b = 1, then a carry must be generated 

    assign sum = prop ^ cin; 
    assign cout = gen | prop & cin; 

endmodule