`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.12.2026 09:54:39
// Design Name: 
// Module Name: FA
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


module FA(input wire A,
          input wire B,
          input wire Cin,
          output reg sum,
          output reg cout);
always@(*)begin
   sum=A^B^Cin;
   cout=Cin&(A^B)|(A&B);
end
endmodule
