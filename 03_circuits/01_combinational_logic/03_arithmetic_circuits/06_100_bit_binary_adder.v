// HDLBits: 100-bit binary adder
// Section: 03_circuits/01_combinational_logic/03_arithmetic_circuits
// Author: Rohtak Patwardhan 

module top_module( 
    input [99:0] a, b,
    input cin, 
    output cout, 
    output [99:0] sum
);

    wire [99:0] carry_out; 
    wire [99:0] carry_in = {carry_out[98:0], cin};


    genvar i; 
    generate 
        for (i = 0; i < 100; i = i + 1) begin : fa
            fa fa0(a[i], b[i], carry_in[i], carry_out[i], sum[i]);
        end
    endgenerate

    assign cout = carry_out[99]; 

endmodule 

module fa( 
    input a,b, cin,
    output cout, sum 
); 

    wire g, p; 
    assign g = a & b; 
    assign p = a ^ b; 

    assign sum = p ^ cin; 
    assign cout = g | p & cin; 
endmodule 
