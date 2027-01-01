// HDLBits: Slow decade counter
// Section: 03_circuits/02_sequential_logic/02_counters
// Author: Rohtak Patwardhan 

module top_module( 
    input clk, slowena, reset,
    output [3:0] q
);

    always @(posedge clk) begin 
        if (slowena && q < 4'b1001) q <= q + 1; 
            else q <= q; 
        if (q == 4'b1001 && slowena) q <= 4'b0;
        if (reset) q <= 4'b0;
    end 

endmodule
