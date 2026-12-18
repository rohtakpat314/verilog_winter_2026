// HDLBits: Generate for-loop: 100-bit binary adder 2
// Section: 02_verilog_language/05_more_verilog_features
// Author: Rohtak Patwardhan 

module top_module( 
    input [99:0] a, b,
    input cin,
    output [99:0] cout,
    output [99:0] sum );

    wire [99:0] carry_in = {cout[98:0], cin}; // carry out of 1st adder (0) feeds cin of 2nd adder (1)
    genvar i; 

    generate
        for (i = 0; i < 100; i = i + 1) begin : fadd
            fadd f0(
                .a(a[i]), 
                .b(b[i]),
                .cin(carry_in[i]),
                .cout(cout[i]),
                .sum(sum[i])
            );
        end 
    endgenerate
endmodule

module fadd( 
    input a, b, cin,
    output cout, sum );

    wire prop; 
    wire gen;

    assign gen = a & b;
    assign prop = a ^ b; 

    assign sum = prop ^ cin; 
    assign cout = gen | prop & cin;  

endmodule
