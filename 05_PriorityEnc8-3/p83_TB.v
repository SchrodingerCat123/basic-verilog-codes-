`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.12.2026 12:51:40
// Design Name: 
// Module Name: p83_TB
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


module p83_TB();
reg [7:0]D;
wire valid;
wire [2:0]Y;
priority83 dut(.D(D),.valid(valid),.Y(Y));
  initial begin
  D=8'b00100010;
  #10;
  D=8'b10001001;
  #10;
  D=8'b01011000;
  #10;
  D=8'b0;
  #10;
  D=8'b00000001;
  #10;
  $finish;
  end
endmodule
