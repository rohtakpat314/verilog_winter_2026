// HDLBits: Generate for-loop: 100-digit BCD adder
// Section: 02_verilog_language/05_more_verilog_features
// Author: Rohtak Patwardhan 

module top_module( 
    input [399:0] a, b,
    input cin,
    output cout,
    output [399:0] sum );

    wire [99:0] c; // mistake originally (wire dec) 
    wire [99:0] carry_in = {{c[98:0]},cin};  

    genvar i; 

    generate
        for (i = 0; i < 100; i = i+1) begin : bcd_fadd
            bcd_fadd b0(
                .a(a[(4*i+3):4*i]), // no implicit multiplication, cannot write 4i
                .b(b[(4*i+3):4*i]),
                .cin(carry_in[i]), 
                .cout(c[i]), // mistake originally
                .sum(sum[(4*i+3):4*i])
            );
        end
    endgenerate

    assign cout = c[99]; // mistake originally

endmodule
