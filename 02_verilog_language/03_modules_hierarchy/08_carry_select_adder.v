// HDLBits: Carry-select adder
// Section: 02_verilog_language/03_modules_hierarchy
// Author: Rohtak Patwardhan 

module top_module(
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);

    wire cout;
    wire [15:0] sum0, sum1; 

    add16 a1(a[15:0], b[15:0], 1'b0, sum[15:0], cout);

    add16 a2_cin0(a[31:16], b[31:16], 1'b0, sum0, );
    add16 a2_cin1(a[31:16], b[31:16], 1'b1, sum1, );

    assign sum[31:16] = (cout == 1'b0) ? sum0 : sum1; 

endmodule
