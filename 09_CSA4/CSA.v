`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.12.2026 19:35:18
// Design Name: 
// Module Name: CSA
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

module FA(input A,input  B,input Cin,output S,output C);

assign S=A^B^Cin;
assign C=(A&B)|(Cin&A)|(Cin&B);

endmodule

module MUX(input D0,input D1,input sel,output Y);

assign Y=sel?D1:D0;

endmodule

module CSA(input [3:0]a,input [3:0]b,input cin,output [3:0] s,output c);
wire [3:0]C0;
wire [3:0]C1;
wire [3:0]s0;
wire [3:0]s1;

 FA F0C0(.A(a[0]),.B(b[0]),.Cin(1'b0),.S(s0[0]),.C(C0[0]));
 FA F1C0(.A(a[1]),.B(b[1]),.Cin(C0[0]),.S(s0[1]),.C(C0[1]));
 FA F2C0(.A(a[2]),.B(b[2]),.Cin(C0[1]),.S(s0[2]),.C(C0[2]));
 FA F3C0(.A(a[3]),.B(b[3]),.Cin(C0[2]),.S(s0[3]),.C(C0[3]));

 FA F0C1(.A(a[0]),.B(b[0]),.Cin(1'b1),.S(s1[0]),.C(C1[0]));
 FA F1C1(.A(a[1]),.B(b[1]),.Cin(C1[0]),.S(s1[1]),.C(C1[1]));
 FA F2C1(.A(a[2]),.B(b[2]),.Cin(C1[1]),.S(s1[2]),.C(C1[2]));
 FA F3C1(.A(a[3]),.B(b[3]),.Cin(C1[2]),.S(s1[3]),.C(C1[3]));
 
 MUX CARRY(.D0(C0[3]),.D1(C1[3]),.sel(cin),.Y(c));
 MUX  SUM0(.D0(s0[0]),.D1(s1[0]),.sel(cin),.Y(s[0]));
 MUX  SUM1(.D0(s0[1]),.D1(s1[1]),.sel(cin),.Y(s[1]));
 MUX  SUM2(.D0(s0[2]),.D1(s1[2]),.sel(cin),.Y(s[2]));
 MUX  SUM3(.D0(s0[3]),.D1(s1[3]),.sel(cin),.Y(s[3]));
  
 
 



endmodule
