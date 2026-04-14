`timescale 1ns / 1ps

module VGA(
    input clk,
    output Hsynq,
    output Vsynq,
    output [3:0]Red,
    output [3:0]Green,
    output [3:0]Blue
    );
    
    wire clk_25MHz;
    wire enable_V_counter;
    wire [15:0]H_count;
    wire [15:0]V_count;
    
    clk_divider VGAclock(clk, clk_25MHz);
    horizontal_counter VGA_Horiz(clk_25MHz, H_count, enable_V_counter); 
    vertical_counter VGA_verti(clk_25MHz, enable_V_counter, V_count);
    screen VGA_screen(clk, H_count, V_count, Red, Green, Blue);
    
    assign Hsynq = (H_count>=656 && H_count <= 751)?1'b1:1'b0;
    assign Vsynq = (V_count>=513 && V_count <= 514)?1'b1:1'b0;
    
     
endmodule
