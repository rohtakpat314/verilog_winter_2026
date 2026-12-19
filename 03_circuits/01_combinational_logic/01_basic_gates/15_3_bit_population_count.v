// HDLBits: 3-bit population count
// Section: 03_circuits/01_combinational_logic/01_basic_gates
// Author: Rohtak Patwardhan 

module top_module( 
    input [2:0] in,
    output reg [1:0] out ); // anything assigned in "always" must be of type reg

    integer i; 

    always @(*) begin
        out = 0; // need an out value beforehand as a default 
        for (i = 0; i < 3; i = i + 1) out = out + in[i]; 
    end

endmodule
