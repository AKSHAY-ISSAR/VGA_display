`timescale 1ns / 1ps

module screen(
    input clk,
    input [15:0]H_count,
    input [15:0]V_count,
    output reg [3:0]Red,
    output reg [3:0]Green,
    output reg [3:0]Blue
    );
    
    //assign Red = (H_count < 784 && H_count >143 && V_count >34 && V_count <515)? 4'hf:4'h0;
    //assign Green = (H_count < 784 && H_count >143 && V_count >34 && V_count <515)? 4'hf:4'h0;
    //assign Blue = (H_count < 784 && H_count >143 && V_count >34 && V_count <515)? 4'hf:4'h0;
    
    always@ (posedge clk) begin
        if((H_count < 640) && (V_count <480))
        begin
        if(H_count<213) begin
            Red <= 4'hf;
            Green <= 4'h0;
            Blue <= 4'h0; end
        else if(H_count<426) begin
            Red <= 4'h0;
            Green <= 4'hf;
            Blue <= 4'h0; end
        else begin
            Red <= 4'h0;
            Green <= 4'h0;
            Blue <= 4'hf; end
        end
        else begin
            Red <= 4'h0;
            Green <= 4'h0;
            Blue <= 4'h0;
        end
    end
endmodule
