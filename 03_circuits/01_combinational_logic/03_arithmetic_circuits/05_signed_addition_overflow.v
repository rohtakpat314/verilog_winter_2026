// HDLBits: Signed addition overflow
// Section: 03_circuits/01_combinational_logic/03_arithmetic_circuits
// Author: Rohtak Patwardhan 

module top_module (
    input [7:0] a,
    input [7:0] b,
    output [7:0] s,
    output overflow
); //
 
    assign s[7:0] = a[7:0] + b[7:0]; 
    assign overflow = (a[7] == b[7]) && (s[7] != a[7]);

endmodule
