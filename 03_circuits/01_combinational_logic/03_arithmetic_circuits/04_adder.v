// HDLBits: Adder
// Section: 03_circuits/01_combinational_logic/03_arithmetic_circuits
// Author: Rohtak Patwardhan 

module top_module (
    input [3:0] x,
    input [3:0] y, 
    output [4:0] sum);

    genvar i; 
    
    wire [3:0] cout;
    wire [3:0] cin = {cout[3:0], 1'b0}; 

    generate
        for (i = 0; i < 4; i = i + 1) begin : fa
            fa f0(x[i], y[i], cin[i], cout[i], sum[i]); 
        end 
    endgenerate

    always @(*) sum[4] = cout[3]; 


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