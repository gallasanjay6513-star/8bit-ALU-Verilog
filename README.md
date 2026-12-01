# 8-Bit Arithmetic Logic Unit (ALU) Design Using Verilog HDL

## Project Overview
This project implements an 8-bit Arithmetic Logic Unit (ALU) using Verilog HDL. The ALU performs arithmetic and logical operations based on a 3-bit opcode.

The design was simulated using ModelSim and its RTL schematic was analyzed using Xilinx Vivado 2016.4.

## Features
- 8-bit input operands (A and B)
- 3-bit opcode selection
- Addition
- Subtraction
- Bitwise AND
- Bitwise OR
- Bitwise XOR
- Multiplication
- Carry flag generation
- Zero flag generation

## Opcode Table

| Opcode | Operation |
|:---:|---|
| 000 | Addition |
| 001 | Subtraction |
| 010 | AND |
| 011 | OR |
| 100 | XOR |
| 101 | Multiplication |
| 110 | Reserved |
| 111 | Reserved |

## Tools Used
- Verilog HDL
- ModelSim
- Xilinx Vivado 2016.4
- Windows 10

## Project Structure

```text
8bit-ALU-Verilog/
│
├── 8bit_ALU_Project/
│   ├── RTL/
│   ├── TB/
│   └── DOCS/
│
└── README.md
```

## Verification
The ALU was verified using a Verilog testbench in ModelSim.

- 12 test cases executed
- Arithmetic operations verified
- Logical operations verified
- Carry and Zero outputs checked
- All tests passed according to the simulation transcript

## Simulation Results
The project includes:
- Vivado RTL schematic
- ModelSim simulation waveform
- ModelSim testbench transcript
- Project documentation

## Learning Outcomes
- Verilog RTL design
- Combinational circuit design
- ALU architecture
- Testbench development
- Functional verification
- ModelSim simulation
- Vivado RTL schematic analysis

## Author
**Sanjay**

B.Tech – Electronics and Communication Engineering

## Project Status
Completed – RTL Design and Functional Simulation
