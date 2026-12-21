// HDLBits: Half adder
// Section: 03_circuits/01_combinational_logic/03_arithmetic_circuits
// Author: Rohtak Patwardhan

module top_module (
    input a, b,
    output cout, sum
); 

    assign sum = a ^ b; 
    assign cout = a & b;

endmodule