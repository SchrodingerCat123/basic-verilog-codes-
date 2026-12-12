`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.12.2026 13:27:47
// Design Name: 
// Module Name: fifos_tb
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


module tb;
    reg clk = 0, rst = 1, wr_en = 0, rd_en = 0;
    reg [7:0] din = 0;
    wire [7:0] dout;
    wire full, empty;
    integer i;

    sync_fifo uut(.clk(clk), .rst(rst), .wr_en(wr_en), .rd_en(rd_en),
                  .din(din), .dout(dout), .full(full), .empty(empty));

    always #5 clk = ~clk;

    initial begin
        @(negedge clk) rst = 0;

        // write 9 values; the 9th is ignored because the FIFO is full
        for (i = 1; i <= 9; i = i + 1) begin
            wr_en = 1; din = i;
            @(negedge clk);
            $display("write %0d  full=%b", i, full);
        end
        wr_en = 0;

        // read 8 values
        for (i = 1; i <= 8; i = i + 1) begin
            rd_en = 1;
            @(negedge clk);
            $display("read %0d  empty=%b", dout, empty);
        end
        rd_en = 0;
        $finish;
    end
endmodule