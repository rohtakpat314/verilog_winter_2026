// HDLBits: DFFs and gates
// Section: 03_circuits/02_sequential_logic/01_latches_and_flip_flops
// Author: Rohtak Patwardhan 

module top_module (
    input clk,
    input x,
    output z
); 

    reg Q1, Q2, Q3;

    initial begin // need to use initial begin to set initial values 
        Q1 = 1'b0; 
        Q2 = 1'b0; 
        Q3 = 1'b0; 
    end
    
    always @(posedge clk) begin
        Q1 <= Q1 ^ x;
        Q2 <= ~Q2 & x;
        Q3 <= ~Q3 | x;   
    end
    
    assign z = ~(Q1 | Q2 | Q3);

endmodule
