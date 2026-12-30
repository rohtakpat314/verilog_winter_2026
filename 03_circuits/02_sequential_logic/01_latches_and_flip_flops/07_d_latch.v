// HDLBits: D Latch
// Section: 03_circuits/02_sequential_logic/01_latches_and_flip_flops
// Author: Rohtak Patwardhan 

module top_module(
    input d, ena,
    output q
);

    assign q = (ena == 1'b1) ? d : q; 

endmodule