`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.12.2026 11:25:44
// Design Name: 
// Module Name: ALU4_tb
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


module ALU4_tb();
reg [3:0] A,B;
reg [2:0] opcode;
wire[3:0]Y;
integer i,j,k;
ALU4 dut(.A(A),.B(B),.opcode(opcode),.Y(Y));
initial begin
    for(i=0;i<16;i=i+1)begin
        for(j=0;j<16;j=j+1)begin
            for(k=0;k<8;k=k+1)begin
                A=i;
                B=j;
                opcode=k;
                #10;
             end
         end
     end
     
    $finish;
    end
endmodule
