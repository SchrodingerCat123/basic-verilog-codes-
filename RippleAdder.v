`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.12.2026 09:28:02
// Design Name: 
// Module Name: RippleAdder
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


module RippleAdder(input wire [3:0]A,
                   input wire [3:0]B,
                   input wire cin,
                   output wire [3:0] sum,
                   output wire cout);
wire c1,c2,c3;
FA F1(.A(A[0]),.B(B[0]),.Cin(cin),.sum(sum[0]),.cout(c1));
FA F2(.A(A[1]),.B(B[1]),.Cin(c1),.sum(sum[1]),.cout(c2)); 
FA F3(.A(A[2]),.B(B[2]),.Cin(c2),.sum(sum[2]),.cout(c3)); 
FA F4(.A(A[3]),.B(B[3]),.Cin(c3),.sum(sum[3]),.cout(cout)); 
endmodule
