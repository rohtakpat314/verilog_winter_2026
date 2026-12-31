// skid buffer logic, Rohtak Patwardhan 

module skid_buffer #(parameter DATA_WIDTH = 8) ( 
	input wire clk, rst, s_valid, m_ready,
    input wire [DATA_WIDTH-1:0] s_data,
	output reg s_ready, m_valid,
    output reg [DATA_WIDTH-1:0] m_data
); 
    
    reg [DATA_WIDTH-1:0] skid_data; 
    reg skid_valid; 
    
    always @(posedge clk) begin 
        if (rst) begin // reset conditions
            m_valid <= 1'b0; 
            skid_valid <= 1'b0; 
            s_ready <= 1'b1; 
            m_data <= {DATA_WIDTH{1'b0}}; 
            skid_data <= {DATA_WIDTH{1'b0}};
        end else begin 
            if (m_ready || ~m_valid) begin 
                if (skid_valid) begin // take skid register input (skid_data) since its valid
                    m_data <= skid_data;
                    m_valid <= 1'b1; 
                    skid_valid <= 1'b0; 
                    s_ready <= 1'b1; 
                end else begin // take current upstream input s_data
                    m_data <= s_data; 
                    m_valid <= s_valid; 
                    s_ready <= 1'b1; 
                end
            end else if (s_valid && s_ready) begin 
                skid_data <= s_data; 
                skid_valid <= 1'b1; 
                s_ready <= 1'b0; 
            end      
        end 
    end   
endmodule