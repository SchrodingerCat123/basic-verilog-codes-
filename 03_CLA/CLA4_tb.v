`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.12.2026 12:15:52
// Design Name: 
// Module Name: CLA4_tb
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



`timescale 1ns / 1ps

module cla4_tb();

reg [3:0] A, B;
reg Cin;

wire [3:0] Sum;
wire Cout;

reg [4:0] expected;
integer i;

// DUT instantiation
CLA4 dut(
    .A(A),
    .B(B),
    .Cin(Cin),
    .Sum(Sum),
    .Cout(Cout)
);

initial begin

    for(i = 0; i < 100; i = i + 1) begin

        A = $random;
        B = $random;
        Cin = $random;

        expected = {1'b0, A} + {1'b0, B} + Cin;

        #10;

        if({Cout, Sum} !== expected)
            $display("FAIL: A=%b B=%b Cin=%b Expected=%b Actual=%b",
                     A, B, Cin, expected, {Cout, Sum});
        else
            $display("PASS: A=%b B=%b Cin=%b Result=%b",
                     A, B, Cin, {Cout, Sum});

    end

    $display("Simulation completed.");
    $finish;

end

endmodule
