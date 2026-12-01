# 8-bit ALU Design using Verilog HDL

## 1. Introduction
An Arithmetic Logic Unit (ALU) is an important component of a digital system. It performs arithmetic and logical operations on binary data.

This project implements an 8-bit ALU using Verilog HDL.

## 2. Objective
To design and simulate an 8-bit ALU that performs arithmetic and logical operations and generates status flags.

## 3. Tools Used
- Verilog HDL
- ModelSim
- Windows OS

## 4. ALU Specifications

**Inputs:**
- A: 8-bit input
- B: 8-bit input
- OP: 3-bit operation selector

**Outputs:**
- Result: 8-bit output
- Carry: 1-bit status flag
- Zero: 1-bit status flag

## 5. Operations

| Opcode | Operation |
|---|---|
| 000 | Addition |
| 001 | Subtraction |
| 010 | AND |
| 011 | OR |
| 100 | XOR |
| 101 | Multiplication |
| 110 | Reserved |
| 111 | Reserved |

## 6. Working Principle
The ALU receives two 8-bit binary inputs and a 3-bit opcode.

Based on the opcode, the ALU performs the selected arithmetic or logical operation.

The result is generated at the output along with carry and zero flags.

The design uses combinational logic and does not require a clock signal.

## 7. Simulation
The design and testbench were compiled and simulated using ModelSim.

Different input combinations were applied to verify all ALU operations.

The waveform was observed to verify the input and output signals.

## 8. Verification
The testbench checks:
- Addition
- Subtraction
- AND operation
- OR operation
- XOR operation
- Multiplication
- Carry and borrow conditions
- Zero output condition

The testbench contains 12 test cases.

## 9. Result
The 8-bit ALU was successfully designed using Verilog HDL.

Compilation completed with zero errors. Simulation results and waveforms were generated to verify the ALU operations.

## 10. Conclusion
The 8-bit ALU project demonstrates the implementation of arithmetic and logical operations using Verilog HDL.

The design was successfully simulated and verified using ModelSim.
