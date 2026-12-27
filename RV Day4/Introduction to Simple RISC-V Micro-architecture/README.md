# Introduction to Simple RISC-V Micro-architecture

> "Every instruction tells a story of data flowing through the processor."

## Introduction

In this session, I explored the fundamental concepts of **RISC-V Micro-architecture** and learned how the major functional units of a simple RISC-V processor are organized and interconnected.

I studied the processor block diagram and the implementation plan of a single-cycle RISC-V CPU to understand how instructions are fetched, decoded, executed, and written back.

## 1. Example RISC-V Block Diagram

The RISC-V block diagram illustrates the major functional units of a processor and how data flows between them.

<img width="1125" height="600" alt="Screenshot 2026-12-27 083922" src="https://github.com/user-attachments/assets/19009cde-4878-4a48-ae6f-24d68ce3e0c5" />

### Main Functional Units

- **Program Counter (PC):** Holds the address of the instruction to be fetched.
- **Instruction Memory (IMem):** Stores instructions and provides them based on the PC address.
- **Instruction Decoder (Dec):** Decodes instructions and identifies the required operation.
- **Register File Read (RF Rd):** Reads the source operands from the register file.
- **Arithmetic Logic Unit (ALU):** Performs arithmetic and logical operations.
- **Data Memory (DMem):** Handles data read and write operations.
- **Register File Write (RF Wr):** Writes the result back into the destination register.
- **Branch Target:** Determines the target address for branch instructions.

### Working Principle

The processor fetches an instruction from Instruction Memory using the address provided by the Program Counter. The instruction is then decoded, and the required operands are read from the Register File.

The ALU performs the required operation, and the result is written back into the Register File or transferred through the Data Memory path, depending on the instruction.

The next instruction address is determined using the PC update and branch logic.

## 2. Implementation Plan of Single-Cycle RISC-V CPU

The implementation plan illustrates how the major functional units of a single-cycle RISC-V processor are organized using TL-Verilog timing stages.

<img width="908" height="500" alt="Screenshot 2026-12-27 084012" src="https://github.com/user-attachments/assets/060a34cb-d4bf-4753-a0d2-4a86115bec6c" />

### Implementation Steps

The numbered blocks in the diagram represent the following functional steps:

1. **Program Counter:** Provides the instruction address.
2. **Instruction Fetch:** Reads the instruction from Instruction Memory.
3. **Instruction Decode:** Decodes the instruction and identifies the required operation.
4. **Register Read:** Retrieves the source operands from the Register File.
5. **ALU Execution:** Performs the required arithmetic or logical operation.
6. **Register Write:** Writes the result into the destination register.
7. **Branch Target Calculation:** Calculates the target address for branch instructions.

### Timing Representation

The diagram uses TL-Verilog timing notation:

- `@0` – Initial stage containing the Program Counter and Instruction Memory access.
- `@1` – Instruction decoding, register reading, execution, and related processing.
- `@2` – Register write-back stage.

These timing markers illustrate the organization of the processor logic in the TL-Verilog implementation.

## Key Learnings

Through this session, I gained an understanding of:

- The basic organization of a RISC-V processor.
- The functions of different processor components.
- Instruction fetching and decoding.
- Register file read and write operations.
- Arithmetic and logical execution using the ALU.
- Data memory operations.
- Branch target calculation.
- The implementation flow of a single-cycle RISC-V CPU.
- The use of timing stages in TL-Verilog.

## Conclusion

This session helped me understand the internal organization of a simple RISC-V processor and the interaction between its major functional units.

By studying the processor block diagram and implementation plan, I gained a clearer understanding of the instruction execution process and the foundation required for implementing a RISC-V CPU using TL-Verilog.

