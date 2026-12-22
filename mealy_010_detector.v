// 3 state mealy-machine designed for "010" sequence detection

module top_module (
    input wire clk, 
    input wire rst_n, 
    input wire data_in, 
    output reg data_out
); 

    localparam [1:0] IDLE = 2'b00;
    localparam [1:0] SAW_0 = 2'b01; 
    localparam [1:0] SAW_01 = 2'b10; 

    reg [1:0] state, next_state; 

    always @(posedge clk or negedge rst_n) begin 
        if (!rst_n) state <= IDLE; // if asynchronous active-low "rst_n" asserted, go to IDLE
        else state <= next_state; 
    end

    always @(*) begin 
        next_state = IDLE; 
        data_out = 1'b0; 
        case (state)
            IDLE: begin 
                if (data_in == 1'b0) next_state = SAW_0; // seen first 0 out of 010, go to SAW_0
                else next_state = IDLE; // haven't seen first 0 
            end 
            SAW_0: begin 
                if (data_in == 1'b1) next_state = SAW_01; // seen "01" 
                else next_state = SAW_0; // seen a 0, can stay at SAW_0 since it's overlapping, so we've seen the new "first 0"
            end
            SAW_01: begin 
                if (data_in == 1'b0) begin 
                    next_state = SAW_0; // seen "010" output 1 
                    data_out = 1'b1; 
                end else begin 
                    next_state = IDLE; // saw a "1", pattern broken, go back to the start
                end 
            end 
            default: next_state = IDLE; // covers a default case to prevent a breaking system
        endcase
    end

endmodule 