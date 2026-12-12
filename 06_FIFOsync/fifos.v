`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.12.2026 11:26:09
// Design Name: 
// Module Name: fifos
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


module sync_fifo #(
    parameter WIDTH = 8,
    parameter ADDR  = 3                 // depth = 2^ADDR = 8
)(
    input                  clk, rst,
    input                  wr_en, rd_en,
    input      [WIDTH-1:0] din,
    output reg [WIDTH-1:0] dout,
    output                 full, empty
);
    reg [WIDTH-1:0] mem [0:(1<<ADDR)-1];
    reg [ADDR:0]    wptr, rptr;         // one extra bit

    assign empty = (wptr == rptr);
    assign full  = (wptr[ADDR] != rptr[ADDR]) &&
                   (wptr[ADDR-1:0] == rptr[ADDR-1:0]);

    always @(posedge clk) begin
        if (rst) begin
            wptr <= 0;
            rptr <= 0;
            dout <= 0;
        end else begin
            if (wr_en && !full) begin
                mem[wptr[ADDR-1:0]] <= din;
                wptr <= wptr + 1;
            end
            if (rd_en && !empty) begin
                dout <= mem[rptr[ADDR-1:0]];
                rptr <= rptr + 1;
            end
        end
    end
endmodule
