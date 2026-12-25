`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.12.2026 16:21:54
// Design Name: 
// Module Name: CSaveA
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
module FA(input A,B,Cin,output S,C);

assign S=A^B^Cin;
assign C=Cin&(A^B)|(A&B);
endmodule

module CSaveA(input [3:0] A,B,C,D,output[4:0]S,output Cout);
wire [3:0]s0;//stage 1  wire for partial sum and carry
wire [3:0]c0;
//stage 1 of CSA tree
FA stage10(.A(B[0]),.B(C[0]),.Cin(A[0]),.S(s0[0]),.C(c0[0]));
FA stage11(.A(B[1]),.B(C[1]),.Cin(A[1]),.S(s0[1]),.C(c0[1]));
FA stage12(.A(B[2]),.B(C[2]),.Cin(A[2]),.S(s0[2]),.C(c0[2]));
FA stage13(.A(B[3]),.B(C[3]),.Cin(A[3]),.S(s0[3]),.C(c0[3]));

wire [3:0]s1;//stage 2  wire for partial sum and carry
wire [3:0]c1;
//stage 2 of CSA tree
FA stage20(.A(D[0]),.B(s0[0]),.Cin(1'b0),.S(s1[0]),.C(c1[0]));
FA stage21(.A(D[1]),.B(s0[1]),.Cin(c0[0]),.S(s1[1]),.C(c1[1]));
FA stage22(.A(D[2]),.B(s0[2]),.Cin(c0[1]),.S(s1[2]),.C(c1[2]));
FA stage23(.A(D[3]),.B(s0[3]),.Cin(c0[2]),.S(s1[3]),.C(c1[3]));

wire [2:0] c3; //stage 3 wire 
//stage 3 
FA stage30(.A(c1[0]),.B(s1[1]),.Cin(1'b0),.S(S[1]),.C(c3[0]));      //s1
FA stage31(.A(c1[1]),.B(s1[2]),.Cin(c3[0]),.S(S[2]),.C(c3[1]));  //s2
FA stage32(.A(c1[2]),.B(s1[3]),.Cin(c3[1]),.S(S[3]),.C(c3[2])); //s3
FA stage33(.A(c1[3]),.B(c0[3]),.Cin(c3[2]),.S(S[4]),.C(Cout)); //s4
assign S[0]=s1[0];





endmodule