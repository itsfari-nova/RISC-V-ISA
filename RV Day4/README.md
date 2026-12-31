# RV Day 4 – Introduction to RISC-V Micro-Architecture

> *"Understanding how a processor fetches, decodes and controls instructions is the foundation of CPU design."*

## Table of Contents

1. [Introduction](#1-introduction)
2. [Topics Covered](#2-topics-covered)
3. [Introduction to Simple RISC-V Micro-Architecture](#3-introduction-to-simple-risc-v-micro-architecture)
4. [Labs on Fetch and Decode](#4-labs-on-fetch-and-decode)
5. [RISC-V Control Logic](#5-risc-v-control-logic)
6. [Tools and Technologies](#6-tools-and-technologies)
7. [Key Learnings](#7-key-learnings)
8. [Conclusion](#8-conclusion)

---

## 1. Introduction

Day 4 focused on understanding the basic micro-architecture of a RISC-V processor and exploring how instructions are fetched, decoded and controlled during processor execution.

The session introduced the fundamental building blocks of a simple RISC-V CPU using TL-Verilog and Makerchip.

I explored how the Program Counter (PC) keeps track of instruction addresses, how instructions are fetched from instruction memory, and how instruction fields are decoded to identify the operation that needs to be performed.

The session also covered RISC-V control logic, which plays an important role in determining the behaviour of different instructions.

## 2. Topics Covered

The major topics covered during Day 4 were:

- Introduction to Simple RISC-V Micro-Architecture.
- Labs on Fetch and Decode.
- RISC-V Control Logic.

## 3. Introduction to Simple RISC-V Micro-Architecture

This topic introduced the basic organization and working of a simple RISC-V processor.

### 3.1 Understanding RISC-V Architecture

- Introduction to RISC-V instruction set architecture.
- Understanding the basic structure of a processor.
- Exploring the role of different CPU components.
- Understanding how instructions move through the processor.
- Learning the relationship between instruction memory, registers and execution logic.

### 3.2 Processor Components

Studied the important components involved in processor operation:

- Program Counter (PC).
- Instruction Memory.
- Instruction Decoder.
- Register File.
- Arithmetic Logic Unit (ALU).
- Control Logic.

### 3.3 Understanding Instruction Execution

Explored the basic instruction execution process:

1. The Program Counter identifies the instruction address.
2. The instruction is fetched from instruction memory.
3. The fetched instruction is decoded.
4. The processor identifies the required operation.
5. Control signals determine the next processing steps.

## 4. Labs on Fetch and Decode

This section focused on implementing and understanding the Instruction Fetch and Instruction Decode operations.

### 4.1 Instruction Fetch

Instruction Fetch is the first step in processor execution.

Studied and explored:

- The role of the Program Counter.
- Fetching instructions from instruction memory.
- Understanding instruction addresses.
- Updating the Program Counter.
- Generating the next instruction address.
- Understanding the flow of instructions into the processor.

### 4.2 Program Counter

The Program Counter stores the address of the instruction that needs to be fetched.

Important concepts:

- Maintaining the current instruction address.
- Generating the next sequential instruction address.
- Updating the PC during instruction execution.
- Understanding the connection between PC and instruction memory.

### 4.3 Instruction Decode

After fetching an instruction, the processor decodes it to identify the operation and required operands.

Studied:

- Extracting the opcode.
- Identifying source register fields.
- Identifying the destination register field.
- Understanding immediate fields.
- Identifying instruction formats.
- Understanding how decoded information is used by the processor.

### 4.4 Instruction Fields

Explored the important fields of RISC-V instructions:

| Field | Description |
|---|---|
| Opcode | Identifies the instruction type. |
| rd | Destination register. |
| rs1 | First source register. |
| rs2 | Second source register. |
| funct3 | Additional operation information. |
| funct7 | Helps identify specific operations. |
| Immediate | Constant value encoded in the instruction. |

## 5. RISC-V Control Logic

This section focused on understanding how the processor identifies instructions and generates the appropriate control signals.

### 5.1 Instruction Identification

- Understanding opcode-based instruction identification.
- Identifying different instruction categories.
- Understanding the role of funct3 and funct7.
- Recognizing the operation that needs to be performed.

### 5.2 Control Signal Generation

Control logic determines how different parts of the processor operate based on the decoded instruction.

Studied the relationship between instruction decoding and control signal generation.

Important concepts included:

- Instruction-type detection.
- ALU operation selection.
- Register-related control.
- Operand selection.
- Instruction execution control.

### 5.3 Importance of Control Logic

Control logic coordinates the processor components and ensures that the correct operations are performed for each instruction.

It helps the processor determine which operation to execute and how the datapath components should interact.

## 6. Tools and Technologies

The following tools and technologies were used during the session:

- **RISC-V ISA:** Used to understand instruction formats and processor architecture.
- **TL-Verilog:** Used to describe processor hardware and its behaviour.
- **Makerchip:** Used for hardware implementation and simulation.
- **Waveform Viewer:** Used to observe signal behaviour during simulation.
- **Hardware Diagram:** Used to understand the generated processor structure.

## 7. Key Learnings

- Understood the fundamentals of RISC-V micro-architecture.
- Learned the role of the Program Counter.
- Understood instruction fetching from instruction memory.
- Explored instruction decoding and instruction fields.
- Learned how different instruction types are identified.
- Understood the importance of control logic.
- Explored how control signals coordinate processor operations.
- Gained practical exposure to TL-Verilog and Makerchip.

## 8. Conclusion

Day 4 provided a foundation for understanding the internal working of a simple RISC-V processor.

Through the Introduction to Simple RISC-V Micro-Architecture, Labs on Fetch and Decode, and RISC-V Control Logic, I explored how instructions are fetched, decoded and prepared for execution.

The practical work using TL-Verilog and Makerchip helped me understand processor components, instruction flow and control signal generation.

This session established the foundation for further CPU development and pipelining concepts.
