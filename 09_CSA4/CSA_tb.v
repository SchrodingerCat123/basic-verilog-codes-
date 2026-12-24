`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.12.2026 20:37:43
// Design Name: 
// Module Name: CSA_tb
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


module CSA_tb();
reg [3:0]a,b;
reg cin;
wire [3:0] s;
wire c;
CSA dut(a,b,cin,s,c);
integer  i,j,k;

initial begin

for(i=0;i<=15;i=i+1)begin
    for(j=0;j<=15;j=j+1)begin
        for(k=0;k<2;k=k+1)begin
        a=i;
        b=j;
        cin=k;
        #10;
        end
     end
  end
  $finish;
end


endmodule
