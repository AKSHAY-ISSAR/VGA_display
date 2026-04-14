`timescale 1ns / 1ps

module vertical_counter(
    input clk_25MHz,
    input enable_V_counter,
    output reg [15:0]V_count=0
    );
    
    always@ (posedge clk_25MHz) begin
        if(enable_V_counter == 1) begin
            if(V_count < 524)
                V_count <= V_count + 1;
            else
                V_count<= 0;
        end 
    end
    
    
endmodule
