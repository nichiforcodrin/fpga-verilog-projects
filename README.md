# FPGA Verilog Projects

This repository contains small FPGA projects implemented in Verilog HDL.  

## Projects

### 1. Simple ALU
- Supports ADD, SUB, AND, OR, XOR operations
- Inputs:
  - Operand A from switches 0–3
  - Operand B from switches 4–7
  - Operation code from switches 13–15
- Output:
  - Result displayed on LEDs 0–3
- Includes a button to trigger the calculation of the result
- Intended for educational or demonstration purposes

### 2. Finite State Machine (FSM)

- Top-level FSM module implemented in Verilog
- Reads inputs from switches
- Outputs:
  - Logic output (0 or 1) on LEDs 0 and 1
  - Current state on LEDs 8, 9, 10
  - Next state on LEDs 13, 14, 15
- Includes a button to validate state transitions, allowing manual progression to the next state
- Designed for educational/demo purposes