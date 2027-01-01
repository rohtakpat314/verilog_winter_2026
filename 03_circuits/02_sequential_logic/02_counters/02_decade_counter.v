// HDLBits: Decade counter
// Section: 03_circuits/02_sequential_logic/02_counters
// Author: Rohtak Patwardhan 

module top_module (
    input clk,
    input reset,        // Synchronous active-high reset
    output [3:0] q);

    always @(posedge clk) begin
        if (q < 4'b1001 && q >= '0) q <= q + 1; // 9 is max value 
        if (q == 4'b1001) q <= '0; // once it hits 9, wrap around to 0 
        if (reset) q <= '0; // if reset, hit 0 
    end

endmodule
