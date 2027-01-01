// HDLBits: Slow decade counter
// Section: 03_circuits/02_sequential_logic/02_counters
// Author: Rohtak Patwardhan 

module top_module( 
    input clk, slowena, reset,
    output [3:0] q
);

    always @(posedge clk) begin 
        if (reset) begin
            q <= 4'b0;
        end else if (slowena) begin
                if (q == 4'd9) 
                    q <= 4'b0;
                else 
                    q <= q + 1; 
        end
    end 

endmodule
