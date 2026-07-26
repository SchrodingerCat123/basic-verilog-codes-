`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.07.2026 19:45:53
// Design Name: 
// Module Name: siso_4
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


module siso4bit(input clk,rst,serial_in,output  serial_out);
reg [3:0]shift_reg;
always@(posedge clk)begin
    if(rst)begin
        shift_reg<=4'b0;
    end
    else begin
        shift_reg<={shift_reg[2:0],serial_in};//left shift SISO
    end
 end
assign serial_out= shift_reg[3];//Serial out MSB
 
endmodule
