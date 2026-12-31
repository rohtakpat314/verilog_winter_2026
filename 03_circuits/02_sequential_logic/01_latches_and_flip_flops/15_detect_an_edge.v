// HDLBits: Detect an edge
// Section: 03_circuits/02_sequential_logic/01_latches_and_flip_flops
// Author: Rohtak Patwardhan 

module top_module( 
    input [7:0] in,
    input clk, 
    output reg [7:0] pedge
);

    reg [7:0] in2; 
    integer i; 

    always @(posedge clk) begin
        if ((in ^ in2) != '0) begin 
            for (i = 0; i < 8; i = i + 1) begin 
                if (in[i] == 1'b0) pedge[i] <= 1'b0; 
                if (in[i] != in2[i] && in[i] == 1'b1) pedge[i] <= 1'b1; 
                if (in[i] == in2[i] && (in[i] & in2[i])) pedge[i] <= 1'b0;
            end 
        end 
        else pedge <= '0; 
        in2 <= in; 
    end

endmodule

// if in has a 0, pedge has a 0
// if in has a 1, and in2 has a 1, pedge has a 0
// if in has a 1, and in2 has a 0, pedge has a 1