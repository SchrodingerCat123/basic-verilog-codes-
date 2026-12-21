4-bit Sequential Multiplier

Overview
This project implements a 4-bit unsigned sequential multiplier using Verilog HDL.

Unlike a combinational multiplier, which performs multiplication in a single combinational operation, a sequential multiplier uses registers and a clock to perform multiplication over multiple clock cycles.

 Algorithm: Shift and Add

The multiplier uses the conventional Shift-and-Add algorithm.

 Working Principle

1. Load the multiplicand into register M.
2. Load the multiplier into register Q.
3. Initialize accumulator A to zero.
4. Check the least significant bit (Q[0]) of the multiplier.
5. If Q[0] is 1, add M to A. Otherwise, leave A unchanged.
6. Shift the combined accumulator and multiplier right by one bit.
7. Repeat the process for four clock cycles.
8. After four iterations, the final 8-bit product is available.

 Registers and Signals

| Signal | Description |
|---|---|
| M | Stores the multiplicand |
| Q | Stores the multiplier |
| A | Accumulator for partial products |
| count | Tracks the number of iterations |
| load | Loads the input operands |
| enable | Enables multiplication |
| done | Indicates completion |
| product | Stores the final 8-bit result |

## Example

Consider multiplication of 5 × 3.

- Multiplicand (M) = 0101
- Multiplier (Q) = 0011
- Initial accumulator (A) = 0000

The algorithm checks Q[0], conditionally adds M to A, and shifts the combined registers right in each iteration.

Final result:

5 × 3 = 15 = 00001111**

## Verification

A Verilog testbench is used to verify the design.

- Clock period: 10 ns
- Input range: 0 to 15
- Total test combinations: 256
- Maximum product: 225
- Product width: 8 bits

All possible combinations of the two 4-bit unsigned inputs are tested.