// HDLBits: Connecting ports by position
// Section: 02_verilog_language/03_modules_hierarchy
// Author: Rohtak Patwardhan 

module top_module ( 
    input a, 
    input b, 
    input c,
    input d,
    output out1,
    output out2
);

    mod_a inst1(out1,out2,a,b,c,d);

endmodule
