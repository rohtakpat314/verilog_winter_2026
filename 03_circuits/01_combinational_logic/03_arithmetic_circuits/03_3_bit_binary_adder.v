// HDLBits: 3-bit binary adder
// Section: 03_circuits/01_combinational_logic/03_arithmetic_circuits
// Author: Rohtak Patwardhan 

module top_module( 
    input [2:0] a, b,
    input cin,
    output [2:0] cout,
    output [2:0] sum );

    genvar i; 

    wire [3:0] carry_in = {cout[2:0], cin}; // carry out of 1st adder (0) feeds cin of 2nd adder (1)

    generate 
        for (i = 0; i < 3; i = i + 1) begin : fa 
            fa f0(.a(a[i]), .b(b[i]), .cin(carry_in[i]), .cout(cout[i]), .sum(sum[i])); 
        end 
    endgenerate

endmodule



module fa( 
    input a, b, cin,
    output cout, sum
);

    wire p, g; 

    assign p = a ^ b;
    assign g = a & b;

    assign sum = p ^ cin; 
    assign cout = g | p & cin; 

endmodule