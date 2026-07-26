`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.07.2026 20:09:17
// Design Name: 
// Module Name: siso4_tb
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


module siso4_tb();
reg clk,rst,serial_in;
wire serial_out;
//integer i;
//DUT instantiation
siso4bit dut(.clk(clk),.rst(rst),.serial_in(serial_in),.serial_out(serial_out));

initial clk=0;//intializing the Clk
always #10 clk=~clk;//Clock with Time period of 20ns

initial begin
    //Pulling the reset before operation
    rst = 1;
    serial_in = 0;
   
    //Active high Reset for normal  operation
    #10; 
    rst = 0;
    //Sequence fowared 10101011
    serial_in = 1; #20;
    serial_in = 0; #20;
    serial_in = 1; #20;
    serial_in = 0; #20;
    serial_in = 1; #20;
    serial_in = 0; #20;
    serial_in = 1; #20;
    serial_in = 1; #20;
    serial_in = 0; #20;
    #80;

    $finish;
    end
initial begin
    $monitor("Time=%0t,rst=%b,serial_in=%b,serial_out=%b,reg=%b",$time,rst,serial_in,serial_out,dut.shift_reg);
end

endmodule
