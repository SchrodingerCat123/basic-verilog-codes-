`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.07.2026 10:55:47
// Design Name: 
// Module Name: divider_2
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module divider_2(input clk ,rst,output reg clk_out1,clk_out,clk_out2,clk_out3);


    always@(posedge clk or posedge rst)begin
        if(rst)begin
            clk_out<=0;
        end
        else begin
            clk_out<=~clk_out;
         end
     end
    always@(posedge clk_out or posedge rst)begin
        if(rst)begin
            clk_out1<=0;
        end
        else begin
            clk_out1<=~clk_out1;
         end
     end
     always@(posedge clk_out1 or posedge rst)begin
        if(rst)begin
            clk_out2<=0;
        end
        else begin
            clk_out2<=~clk_out2;
         end
     end
     always@(posedge clk_out2 or posedge rst)begin
        if(rst)begin
            clk_out3<=0;
        end
        else begin
            clk_out3<=~clk_out3;
         end
     end
endmodule
