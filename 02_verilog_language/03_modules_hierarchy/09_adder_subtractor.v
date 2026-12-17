// HDLBits: Adder-subtractor
// Section: 02_verilog_language/03_modules_hierarchy
// Author: Rohtak Patwardhan

module top_module( 
    input [31:0] a,
    input [31:0] b,
    input sub,
    output [31:0] sum
);

    wire cout, cout2; 
    wire [31:0] intermediate_b; 

    assign intermediate_b = (sub == 1'b1) ? ((b ^ {32{1'b1}})) : b; // b^b flips all bits, effectively inverting it 

    add16 a1(a[15:0], intermediate_b[15:0], sub, sum[15:0], cout);
    add16 a2(a[31:16], intermediate_b[31:16], cout, sum[31:16], cout2);

endmodule