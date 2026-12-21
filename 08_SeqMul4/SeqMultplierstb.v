`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.12.2026 23:09:15
// Design Name: 
// Module Name: SeqMultplierstb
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



module SeqMultiplier_tb();

    reg clk, rst, load, enable;
    reg [3:0] Multiplicand, Multiplier;

    wire [7:0] product;
    wire done;
    integer i,j;
    // DUT instantiation
    SeqMultiplier dut (
        .clk(clk),
        .rst(rst),
        .load(load),
        .enable(enable),
        .Multiplicand(Multiplicand),
        .Multiplier(Multiplier),
        .product(product),
        .done(done)
    );

    // Clock generation: 10 ns period
    always #5 clk = ~clk;
    task Multiply;
    input reg [3:0] x;
    input reg [3:0] y; 
    begin
        @(negedge clk);
        rst = 0; 
        Multiplicand = x;
        Multiplier = y;
        load = 1;
        @(negedge clk);
        load = 0;
        enable = 1;
        wait(done == 1);
        @(negedge clk);
        enable = 0;
        end
    endtask
    initial begin

        // Initial values
        clk = 0;
        rst = 1;
        load = 0;
        enable = 0;
        Multiplicand = 0;
        Multiplier = 0;
        for(i=0;i<=15;i=i+1)begin
            for(j=0;j<=15;j=j+1)begin
            Multiply(i,j);
            end
         end
        #2000;
        $finish;

    end

endmodule


