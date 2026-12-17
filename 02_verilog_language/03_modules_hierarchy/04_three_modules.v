// HDLBits: Three modules
// Section: 02_verilog_language/03_modules_hierarchy
// Author: Rohtak Patwardhan 

module top_module(
    input clk, 
    input d,
    output q
);

    wire q1, q2; 

    my_dff d1(clk, d, q1);
    my_dff d2(clk, q1, q2);
    my_dff d3(clk, q2, q); // drives output 

endmodule