// HDLBits: Combine circuits A and B
// Section: 03_circuits/01_combinational_logic/01_basic_gates
// Author: Rohtak Patwardhan 


module top_module (input x, input y, output z);

    wire a1_out, a2_out, b1_out, b2_out;

    circuit_a a1(x,y,a1_out); // can use wire outs for the outputs of these submodule circuits 
    circuit_a a2(x,y,a2_out);
    circuit_b b1(x,y,b1_out);
    circuit_b b2(x,y,b2_out); 

    assign z = (a1_out | b1_out) ^ (a2_out & b2_out);

endmodule




module circuit_a(input x, input y, output z);

    assign z = (x ^ y) & x;

endmodule   

module circuit_b( 
    input x,
    input y,
    output z
);

    assign z = ~x ^ y; 
    
endmodule