// HDLBits: Truth tables
// Section: 03_circuits/01_combinational_logic/01_basic_gates
// Author: Rohtak Patwardhan

module top_module( 
    input x3,
    input x2,
    input x1,  
    output f   
);

    assign f = (~x3 & x2) | (x3 & x1);

endmodule
