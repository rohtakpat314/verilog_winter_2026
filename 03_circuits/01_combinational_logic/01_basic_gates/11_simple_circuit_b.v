// HDLBits: Simple circuit B
// Section: 03_circuits/01_combinational_logic/01_basic_gates
// Author: Rohtak Patwardhan

module top_module ( 
    input x,
    input y,
    output z
);

    assign z = ~x ^ y; 
    
endmodule