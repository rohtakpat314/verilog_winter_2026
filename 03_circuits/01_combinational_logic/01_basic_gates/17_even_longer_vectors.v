// HDLBits: Even longer vectors
// Section: 03_circuits/01_combinational_logic/01_basic_gates
// Author: Rohtak Patwardhan 


module top_module( 
    input [99:0] in,
    output [98:0] out_both,
    output [99:1] out_any,
    output [99:0] out_different );

    integer i, j, k;

    always @(*) begin 

        for (i = 0; i < 99; i = i + 1) out_both[i] = in[i] & in[i+1];

        for (j = 99; j > 0; j = j - 1) out_any[j] = in[j] | in[j-1];

        for (k = 0; k < 99; k = k + 1) begin 
            out_different[k] = in[k] ^ in[k+1];
        end
        out_different[99] = in[99] ^ in[0];
    end

endmodule
