`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.08.2026 20:47:11
// Design Name: 
// Module Name: FSM_tb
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


module FSM_tb();
reg clk,rst,din;
wire Q;
FSM_10110_mealy dut(.clk(clk),.rst(rst),.din(din),.Q(Q));
always #5 clk=~clk;
 initial begin
    clk=0;
    rst=1;
    din=0;
    #10
    rst=0;
    din=1; #10;
    din=0; #10;
    din=1; #10;
    din=1; #10;
    din=0; #10;
    din=1; #10;
    din=1; #10;
    din=0; #10;
    
    #60;
    $finish;
 end
    
initial begin
    $monitor("Time=%0t rst=%b din=%b Q=%b ",$time,rst,din,Q);
end
    

endmodule
