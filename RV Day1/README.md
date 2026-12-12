# Introduction to RISC-V ISA and GNU Compiler Toolchain

> "From understanding instructions to designing processors — every great chip begins with an architecture."

Welcome to **Day 01** of my RISC-V learning journey!

In this session, I explored the fundamentals of **RISC-V (Reduced Instruction Set Computer – V)**, an open-standard Instruction Set Architecture (ISA). I learned how the RISC-V architecture connects software instructions, processor implementation, and physical chip layout.

This session introduced the relationship between the instruction set architecture, RTL implementation using Verilog, and the physical design process.

---

## Explore This Repository

- [Concepts Learned](#-concepts-learned)
- [Introduction to RISC-V](#-introduction-to-risc-v)
- [RISC-V Architecture](#-risc-v-architecture)
- [Processor Implementation](#-processor-implementation)
- [Physical Layout](#-physical-layout)
- [Understanding the Course Illustration](#-understanding-the-course-illustration)
- [Key Learnings](#-key-learnings)
- [Summary](#-summary)

---

## Concepts Learned

On the first day of my RISC-V journey, I explored the fundamental concepts behind processor architecture and its implementation. These concepts provide the foundation for understanding how software instructions are executed by hardware.

## Introduction to RISC-V

**RISC-V** is an open-standard Instruction Set Architecture based on Reduced Instruction Set Computer principles.

It provides a flexible and extensible architecture that allows developers, researchers, and organizations to design their own processors.

Unlike proprietary architectures, RISC-V is openly available for implementation and customization.

## What is ISA?

**ISA (Instruction Set Architecture)** acts as an interface between software and hardware.

It defines the instructions that a processor can understand and execute.

An ISA specifies:

- Instruction formats
- Processor registers
- Data types
- Memory access instructions
- Arithmetic and logical operations
- Control flow instructions

## Understanding RISC

**RISC (Reduced Instruction Set Computer)** is a processor design approach that focuses on a simplified instruction set.

Some important characteristics include:

- Simple instruction formats
- Load and store architecture
- Register-based operations
- Efficient instruction execution

<img width="1400" height="900" alt="image" src="https://github.com/user-attachments/assets/682415ed-91ae-4516-9be5-c43afd754e00" />

---

## RISC-V Architecture

RISC-V architecture defines the instructions and rules that a processor must follow to execute programs.

A C program can be compiled into RISC-V machine instructions, which can be examined using disassembly tools.

For example, a C program such as `swap.c` can be compiled and its generated instructions inspected using a RISC-V disassembler.

This helps understand how high-level programming instructions are represented at the processor instruction level.

---

## Processor Implementation

### PicoRV32 CPU Core

PicoRV32 is an example of a RISC-V processor core implemented using Verilog HDL.

The processor implementation describes the hardware logic required to execute RISC-V instructions.

The implementation includes:

- Instruction decoding
- Register operations
- Arithmetic and logical operations
- Control unit logic
- Memory interfacing

The Verilog RTL describes the processor's hardware behavior and serves as the starting point for hardware synthesis.

---

## Physical Layout

After RTL implementation, the design can proceed through the physical design flow to generate a physical representation of the chip.

The physical design process includes:

- Floorplanning
- Placement
- Clock Tree Synthesis (CTS)
- Routing
- Physical verification

The layout represents the physical arrangement of standard cells and interconnections required to implement the processor.

---

# Understanding the Course Illustration

The course illustration connects three important stages of processor development.

The following illustration represents the relationship between RISC-V architecture, processor implementation, and physical chip layout.

<img width="1918" height="1078" alt="Screenshot 2026-12-12 074852" src="https://github.com/user-attachments/assets/0fb7ab46-3adc-49d2-99b9-037027636e4a" />

### 1. RISC-V Architecture

The terminal screenshot shows the disassembly of a C program (`swap.c`) using a RISC-V disassembler.

It demonstrates how a program is represented using RISC-V machine instructions.

### 2. Implementation (PicoRV32 CPU Core)

The Verilog code represents the RTL implementation of the PicoRV32 processor.

It shows how the instruction set architecture is translated into hardware logic.

### 3. Layout (gflow)

The layout screenshot represents the physical implementation of the processor using a physical design flow.

It shows the placement and interconnection of cells that form the physical chip design.

Together, these stages demonstrate the connection between processor architecture, hardware implementation, and physical layout.

---

## Key Learnings

- Understood the meaning of RISC-V and Instruction Set Architecture (ISA).
- Learned the basic principles of RISC architecture.
- Understood the relationship between software instructions and processor hardware.
- Identified PicoRV32 as an example of a RISC-V processor implementation.
- Learned the role of Verilog HDL in describing processor hardware.
- Understood how RTL designs progress towards physical chip layout.
- Explored the connection between architecture, implementation, and physical design.

---

## Summary

Day 01 marked the beginning of my RISC-V learning journey, where I explored the fundamentals of **RISC-V Instruction Set Architecture and processor implementation**.

The session helped me understand how an instruction set architecture defines the operations supported by a processor and how those instructions are implemented using hardware description languages such as Verilog.

I also explored the relationship between the RISC-V architecture, the PicoRV32 processor implementation, and the physical layout generated through the physical design flow.

This introduction provided a foundation for understanding processor architecture and the software-to-hardware development process.

---

<div align="center">

*"Understanding the architecture is the first step towards building a processor."*

</div>
