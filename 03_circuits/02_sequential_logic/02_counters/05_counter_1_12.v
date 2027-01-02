// HDLBits: Counter 1-12
// Section: 03_circuits/02_sequential_logic/02_counters
// Author: Rohtak Patwardhan

module top_module (
    input clk,
    input reset,
    input enable,
    output [3:0] Q,
    output c_enable,
    output c_load,
    output [3:0] c_d
); //


    // Pass the user's enable straight through to the counter.
    assign c_enable = enable;

    // Load (restart at c_d) when reset is asserted, or when enabled and the count is at 12,
    // so the next value is 1 instead of 13.
    assign c_load = reset | (enable && (Q == 4'd12));

    // The value to load: 1 when loading, otherwise 0 
    assign c_d = c_load ? 4'd1 : 4'd0;

    // Instantiate the counter: clock, enable, load, load value, count output.
    count4 the_counter(clk, c_enable, c_load, c_d, Q);

endmodule
