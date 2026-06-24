# 4-Bit Carry Look-Ahead Adder (CLA)

## Overview
This project implements a 4-bit Carry Look-Ahead Adder (CLA) in Verilog.

The CLA improves addition speed by computing carry signals in parallel using generate (G) and propagate (P) signals rather than waiting for ripple propagation as in ripple carry adder.

## Features
- 4-bit addition
- Carry input and carry output
- Generate and Propagate logic
- Verilog RTL implementation
- Simulation testbench 

## Files

### CL_adder.v
RTL implementation of the 4-bit CLA.

### CLA_tb.v
Testbench used for functional verification.

### Sim_waveform.png
Simulation result obtained.

## Example

A = 1010  
B = 1011  
Cin = 0

Result:
Sum = 0101  
Cout = 1

## Author
Delvin John
Digital Design and Verification Engineer
M.Eng