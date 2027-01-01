// HDLBits: Decade counter again
// Section: 03_circuits/02_sequential_logic/02_counters
// Author: Rohtak Patwardhan 

module top_module (
    input clk,
    input reset,
    output [3:0] q);

    always @(posedge clk) begin
        if (q >= 4'b0 && q < 4'b1010) q <= q + 1;
            else q <= 4'b1;
        if (reset) q <= 4'b1; 
    end

endmodule
