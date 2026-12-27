`timescale 1ns/1ps
module tick_gen #(parameter max_cnt = 999999)
(
    input clk, rst, en, 
    output tick,
    output reg [19:0] tick_cnt
);

 assign tick = (tick_cnt == max_cnt);

    always @(posedge (clk) ) 
    begin
        if (rst) 
            tick_cnt <= 20'd0; 
         
        else if (!en || tick)
            tick_cnt <= 20'd0;
        else
             tick_cnt <= tick_cnt + 1;
    end
endmodule