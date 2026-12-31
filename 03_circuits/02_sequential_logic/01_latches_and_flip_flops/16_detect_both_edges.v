// HDLBits: Detect both edges
// Section: 03_circuits/02_sequential_logic/01_latches_and_flip_flops
// Author: Rohtak Patwardhan

module top_module (
    input clk,
    input [7:0] in,
    output [7:0] anyedge
);

    reg [7:0] in_int; 

    always @(posedge clk) begin
        if (in != in_int) anyedge <= in ^ in_int; // ^ since changes imply same bit pos values are DIFF
        if (in == in_int) anyedge <= '0; // if same, anyedge should be 0. nothing changed.
        in_int <= in; // make sure to funnel the old in into in_int to provide a baseline of comparison. 
    end

endmodule
