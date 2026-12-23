// HDLBits: 4-digit BCD adder
// Section: 03_circuits/01_combinational_logic/03_arithmetic_circuits
// Author: Rohtak Patwardhan 

module top_module ( 
    input [15:0] a, b,
    input cin,
    output cout,
    output [15:0] sum );

    wire [3:0] carry_out;
    wire [3:0] carry_in = {carry_out, cin};

    genvar i; 
    generate
        for (i = 0; i < 4; i = i+1) begin : bcd_fadd 
            bcd_fadd b0(a[4*i +: 4], b[4*i +: 4], carry_in[i], carry_out[i], sum[4*i +: 4]); 
        end
    endgenerate

    assign cout = carry_out[3]; 

endmodule
