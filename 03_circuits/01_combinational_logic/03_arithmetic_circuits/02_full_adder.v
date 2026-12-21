// HDLBits: Full adder
// Section: 03_circuits/01_combinational_logic/03_arithmetic_circuits
// Author: Rohtak Patwardhan 

module top_module( 
    input a, b, cin,
    output cout, sum
);

    wire p, g; 

    assign p = a ^ b;
    assign g = a & b;

    assign sum = p ^ cin; 
    assign cout = g | p & cin; 

endmodule