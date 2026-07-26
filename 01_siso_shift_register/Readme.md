***# 4-bit SISO Left Shift Register (Verilog)***



***## Overview***



***This project implements a \*\*4-bit Serial-In Serial-Out (SISO) Shift Register\*\* in Verilog HDL.***



***A SISO shift register accepts one bit of data on every clock pulse and shifts the stored data by one position. The output is available serially from the most significant bit (MSB).***



***---***



***## Features***



***- Serial data input***

***- Serial data output***

***- Active-high synchronous reset***



***---***



***## Project Structure***



***```***

***01\_siso\_shift\_register/***

***├── siso.v***

***├── siso4\_tb.v***

***└── Readme.md***

***```***



***---***



***## Module Description***



***### Inputs***



***| Signal | Description |***

***|--------|-------------|***

***| `clk` | Clock signal |***

***| `rst` | Active-high synchronous reset |***

***| `serial\_in` | Serial input data |***



***### Output***



***| Signal | Description |***

***|--------|-------------|***

***| `serial\_out` | Serial output data |***



***---***



***## Operation***



***- On every positive edge of the clock:***

&#x20; ***- If `rst = 1`, the shift register is cleared.***

&#x20; ***- Otherwise, the input bit (`serial\_in`) is shifted into the register.***

***- The MSB is provided as the serial output.***



***---***



***## Simulation***



***The included testbench verifies:***



***- Reset operation***

***- Serial data shifting***

***- Correct serial output***



***Example input sequence:***



***```***

***10101011***

***```***



***---***



***## Tools Used***



***- Xilinx Vivado***

***- Verilog HDL***





