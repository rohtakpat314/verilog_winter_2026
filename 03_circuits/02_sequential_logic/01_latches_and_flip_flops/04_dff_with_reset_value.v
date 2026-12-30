// HDLBits: DFF with reset value
// Section: 03_circuits/02_sequential_logic/01_latches_and_flip_flops
// Author: Rohtak Patwardhan 

module top_module (
    input clk,
    input reset,
    input [7:0] d,
    output reg [7:0] q
);

    always @(negedge clk) begin 

        if (reset) 
            q <= 'h34; // note: 2'h34 is incorrect since it needs at least 6 bits to represent (0011 0100)
        else 
            q <= d; 
    end

endmodule
