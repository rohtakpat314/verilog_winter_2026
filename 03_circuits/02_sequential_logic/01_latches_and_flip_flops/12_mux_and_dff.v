// HDLBits: Mux and DFF
// Section: 03_circuits/02_sequential_logic/01_latches_and_flip_flops
// Author: Rohtak Patwardhan 

module top_module (
    input clk,
    input w, R, E, L,
    output Q
);

    wire not_Q; 

    always @(posedge clk) begin 
        Q <= (L == 1'b1) ? R : ((E == 1'b1) ? w : Q);
    end

    assign not_Q = ~Q; 

endmodule
