// HDLBits: DFF with asynchronous reset
// Section: 03_circuits/02_sequential_logic/01_latches_and_flip_flops
// Author: Rohtak Patwardhan 

module top_module (
    input            clk,
    input            areset, // active-high asynchronous reset
    input      [7:0] d,
    output reg [7:0] q
);
    always @(posedge clk or posedge areset) begin // asynchronous reset means override clk 
        if (areset)
            q <= 8'd0;
        else
            q <= d;
    end
endmodule