`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.12.2026 10:13:45
// Design Name: 
// Module Name: Rippleadder_tb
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


module Rippleadder_tb();
reg [3:0] A,B;
reg Cin;
wire [3:0] sum;
wire cout;
integer i;
reg [4:0] expected;
RippleAdder dut(.A(A),.B(B),.cin(Cin),.sum(sum),.cout(cout));
     
initial begin
    for(i=0;i<20;i=i+1)begin
      A = $random;
      B = $random;
      Cin = $random;
      expected = {1'b0,A}+{1'b0,B}+Cin;
      #10;
      if({cout,sum} !== expected)
      begin
      $display("FAIL A=%b B=%",A,B);
      end
      else begin
      $display("PASS A=%b B=%b SumCarry=%b%b",A,B,sum,cout);
      end
      
       
    end
  
  $finish;
  end

endmodule
