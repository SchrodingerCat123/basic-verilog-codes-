`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.12.2026 10:49:33
// Design Name: 
// Module Name: ALU4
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


module ALU4(input wire [3:0]A ,input wire [3:0]B ,input wire [2:0]opcode,output reg [3:0]Y);
always@(*)begin
    case(opcode)
   
        3'b000: Y=A+B;
        3'b001: Y=A-B;
        3'b010: Y=A&B;
        3'b011: Y=A|B;
        3'b100: Y=A^B;
        3'b101: Y=~A;
        3'b110: Y=(A<<1);
        3'b111: Y=(A>>1);
        default:Y=0;
        
    endcase
    
end
endmodule
