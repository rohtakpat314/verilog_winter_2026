// HDLBits: D flip-flop
// Section: 03_circuits/02_sequential_logic/01_latches_and_flip_flops
// Author: Rohtak Patwardhan 

module top_module( 
    input clk, 
    input d, 
    output reg q 
);


    // samples at posedge (rising edge) of clock 
    
    always @(posedge clk) q <= d; // use non-blocking assignments for clocked 

endmodule