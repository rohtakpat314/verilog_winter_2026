// HDLBits: NOR
// Section: 03_circuits/01_combinational_logic/01_basic_gates
// Author: Rohtak Patwardhan 

module top_module(
    input in1,
    input in2, 
    output out 
);

    assign out = ~(in1 | in2);

endmodule   