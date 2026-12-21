`timescale 1ns / 1ps

module SeqMultiplier(input clk,input rst,input load,input enable,input [3:0] Multiplicand,input [3:0] Multiplier,output reg [7:0] product,output reg done);

    reg [3:0] A;           // Accumulator
    reg [3:0] M;           // Multiplicand
    reg [3:0] Q;           // Multiplier
    reg [2:0] count;       //counter for iteration

    reg [4:0] sum;         // 5-bit sum (includes carry)
    reg [8:0] shifted;     // {A,Q} after shifted

    // Combinational datapath
    always @(*) begin

        // Sum with 0 appended to make width 5
        sum = {1'b0, A};

        // Check LSB of multiplier Q[0]
        if (Q[0] == 1'b1)
            sum = {1'b0, A} + {1'b0, M};

        //LSR {A,Q}
        shifted = {sum, Q} >> 1;

    end

    // Sequential control 
    always @(posedge clk or posedge rst) begin
        if (rst) begin

            A       <= 0;
            M       <= 0;
            Q       <= 0;
            count   <= 0;
            product <= 0;
            done    <= 0;

        end

        // Load operands
        else if (load) begin

            A     <= 0;
            M     <= Multiplicand;
            Q     <= Multiplier;
            count <= 0;
            done  <= 0;

        end

        // Perform multiplication
        else if (enable && !done) begin
            A <= shifted[7:4];
            Q <= shifted[3:0];
            count <= count + 1'b1;

            // Check for terminating all operation 
            if (count == 3'd3) begin
                product <= shifted[7:0];
                done <= 1'b1;
            end
        end
    end
endmodule
