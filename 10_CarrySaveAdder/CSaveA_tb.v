`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.12.2026 17:21:04
// Design Name: 
// Module Name: CSaveA_tb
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


module CSaveA_tb();
reg [3:0] A,B,C,D;
wire [4:0] S;
wire Cout;
CSaveA dut(A,B,C,D,S,Cout);
integer i,j,k,l;

initial begin
for(i=0;i<=15;i=i+1)begin
    for(j=0;j<=15;j=j+1)begin
        for(k=0;k<=15;k=k+1)begin
            for(l=0;l<=15;l=l+1)begin
            A=i;
            B=j;
            C=k;
            D=l;
            #10;
            end
         end
      end
   end
   $finish;   
    
end
endmodule
