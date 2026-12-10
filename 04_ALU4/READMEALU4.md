# 4-Bit ALU – Verilog

## Logic

A 4-bit ALU performs eight operations selected using a 3-bit opcode.

| Opcode | Operation | Logic |
|:---:|---|---|
| `000` | Addition | `Y = A + B` |
| `001` | Subtraction | `Y = A - B` |
| `010` | AND | `Y = A & B` |
| `011` | OR | `Y = A | B` |
| `100` | XOR | `Y = A ^ B` |
| `101` | NOT | `Y = ~A` |
| `110` | Left Shift | `Y = A << 1` |
| `111` | Right Shift | `Y = A >> 1` |

## Signals

| Signal | Width | Description |
|---|---:|---|
| `A` | 4 bits | First input operand |
| `B` | 4 bits | Second input operand |
| `opcode` | 3 bits | Selects the ALU operation |
| `Y` | 4 bits | Result of the selected operation |

## Simulation

The testbench applies input values to `A` and `B`, iterates through all eight opcode values, and observes the corresponding output `Y`.

![ALU Simulation Waveform](ALU4_waveform.jpg)