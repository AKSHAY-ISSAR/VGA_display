`timescale 1ns / 1ps

module clk_divider(
    input clk,
    output reg clk_25MHz=0 
    );
    
    integer counter =0;
    
    always@ (posedge clk)
    begin
    if(counter != 3)
    begin
        counter <= counter +1;
        clk_25MHz <= 1'b0;
    end
    else 
    begin
        counter <= 0;
        clk_25MHz <= 1'b1;
    end
    end
    
    
    
endmodule
