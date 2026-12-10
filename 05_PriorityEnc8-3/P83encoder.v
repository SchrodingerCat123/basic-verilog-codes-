`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.12.2026 12:49:20
// Design Name: 
// Module Name: P83encoder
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


module priority83(input wire [7:0]D,output reg valid,output reg [2:0] Y);
    always@(*)begin
        casez(D)
            8'b1???????:begin Y=3'b111;valid=1;end
            8'b01??????:begin Y=3'b110;valid=1;end
            8'b001?????:begin Y=3'b101;valid=1;end
            8'b0001????:begin Y=3'b100;valid=1;end
            8'b00001???:begin Y=3'b011;valid=1;end
            8'b000001??:begin Y=3'b010;valid=1;end
            8'b0000001?:begin Y=3'b001;valid=1;end
            8'b00000001:begin Y=3'b000;valid=1;end
            default:begin Y=3'b000;valid=0;end
        endcase
end


endmodule