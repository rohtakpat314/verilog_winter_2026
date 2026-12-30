// HDLBits: DFF with byte enable
// Section: 03_circuits/02_sequential_logic/01_latches_and_flip_flops
// Author: Rohtak Patwardhan 

module top_module (
    input clk,
    input resetn,
    input [1:0] byteena,
    input [15:0] d,
    output [15:0] q
);

    always @(posedge clk) begin
        if (byteena[1]) begin 
             if (~resetn) q[15:8] <= 8'b0; 
             else q[15:8] <= d[15:8];
        end
        if (byteena[0]) begin 
             if (~resetn) q[7:0] <= 8'b0; 
             else q[7:0] <= d[7:0];
        end
    end

endmodule
