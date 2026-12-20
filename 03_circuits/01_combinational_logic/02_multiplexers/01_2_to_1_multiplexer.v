// HDLBits: 2-to-1 multiplexer
// Section: 03_circuits/01_combinational_logic/02_multiplexers
// Author: Rohtak Patwardhan

module top_module( 
    input a,
    input b,
    input sel, 
    output out 
); 

    always @(*) begin
        case (sel) 
            1'b0: out = a;
            1'b1: out = b; 
            default: out = 1'b0; 
        endcase
    end

endmodule

// could also write assign out = (sel == 1'b0) ? a : b; 