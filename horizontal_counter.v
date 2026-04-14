`timescale 1ns / 1ps

module horizontal_counter(
    input clk_25MHz,
    output reg [15:0]H_count=0,
    output reg enable_V_counter=0
    
    );
    
    
    always@ (posedge clk_25MHz)
    begin
        if(H_count <799) begin
            H_count <= H_count + 1'b1;
            enable_V_counter <= 0;
        end
        else begin
            H_count <= 0;
            enable_V_counter <= 1; 
        end
    end
    
endmodule
