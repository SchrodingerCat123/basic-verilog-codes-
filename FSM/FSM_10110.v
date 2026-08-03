`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.08.2026 20:33:03
// Design Name: 
// Module Name: FSM_10110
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


module FSM_10110_mealy(input clk,rst,din,output  Q);
reg [2:0] present,next_state;
parameter A=3'd0,
          B=3'd1,
          C=3'd2,
          D=3'd3,
          E=3'd4;
    always@(posedge clk or posedge rst)begin
        if(rst)begin
            present<=A;
        end
        else begin
            present<=next_state;
        end
    end
    always@(*)begin
        case(present)
            A:next_state=din?B:A;
            B:next_state=din?B:C;
            C:next_state=din?D:A;  
            D:next_state=din?E:C;
            E:next_state=din?B:C;
            default:next_state=A;
        endcase
    end
    assign Q=(present==E&&din==1'b0);
    
      
         
        

endmodule
