`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.07.2026 10:58:45
// Design Name: 
// Module Name: divider_tb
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


module divider_tb();
reg clk ,rst;
wire clk_out1;
divider_2 dut(.clk(clk),.rst(rst),.clk_out1(clk_out1),.clk_out(clk_out),.clk_out2(clk_out2),.clk_out3(clk_out3));
initial begin 
    clk=0;
end
always #5 clk=~clk;
initial begin
    clk=0;
    rst=1;
    #10
    rst=0;
    
    #200;
    $finish;
end

endmodule
