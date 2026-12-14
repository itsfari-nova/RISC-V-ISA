# Application Binary Interface (ABI)

> "An interface connects two systems by defining how they communicate, while hiding unnecessary implementation details."

## Overview

In this session, I learned about the **Application Binary Interface (ABI)** and its role in connecting application software with the underlying hardware.

ABI defines the low-level conventions that allow compiled programs, libraries, and the operating system to work together. It provides rules for how software components interact at the binary level.

## Explore This README

- [Introduction to ABI](#-introduction-to-abi)
- [Understanding ABI Through an Example](#-understanding-abi-through-an-example)
- [ABI in Computer Systems](#-abi-in-computer-systems)
- [ABI, API and ISA](#-abi-api-and-isa)
- [ABI and RISC-V Registers](#-abi-and-risc-v-registers)
- [Software-to-Hardware Flow](#-software-to-hardware-flow)
- [Key Learnings](#-key-learnings)

---

## Introduction to ABI

**ABI stands for Application Binary Interface.**

It defines the rules that compiled programs must follow when interacting with other software components and the operating system.

ABI specifies conventions such as:

- How function arguments are passed.
- How function return values are handled.
- How registers are used.
- How the stack is organized.
- How compiled programs interact with system-level software.

ABI provides a standard way for different software components to communicate.

## Understanding ABI Through an Example

ABI can be understood through the example of a building and its users.

A user does not need to know every internal detail of a building, such as its bricks, plumbing, or construction methods. The user interacts with the building through its accessible features.

Similarly, software components interact through a defined interface without needing to know every internal implementation detail.

<img width="1900" height="1070" alt="Screenshot 2026-12-14 213829" src="https://github.com/user-attachments/assets/6d1e0867-b7d2-49ba-b58b-fd9b5bc5b742" />

**My understanding:**

- The internal implementation represents the hidden details.
- The interface provides a common way to interact.
- Users interact with the available features without knowing the complete internal structure.

## ABI in Computer Systems

The same concept applies to computer systems.

An application interacts with the computer through defined interfaces. The application does not need to know every internal detail of the processor or its implementation.

The interface provides access to the required functionality.

<img width="1900" height="1017" alt="Screenshot 2026-12-14 213852" src="https://github.com/user-attachments/assets/87982d18-3628-4967-a430-647656e9fb08" />

**My understanding:**

- Different computer implementations may have different internal designs.
- The interface provides a common way for users and software to access functionality.
- Internal implementation details can change while the interface remains consistent.

## ABI, API and ISA

While studying ABI, I also understood the importance of distinguishing it from API and ISA.

### 1. API – Application Programming Interface

API defines how application software communicates with libraries or other software components.

For example:
- `stdio.h` in C
- `java.text` in Java
- Standard library functions

### 2. ABI – Application Binary Interface

ABI defines how compiled software components communicate at the binary level.

It includes:
- Function calling conventions.
- Register usage conventions.
- Stack organization.
- Binary-level interaction with the operating system.

### 3. ISA – Instruction Set Architecture

ISA defines the instructions that a processor supports.

Examples:
- RISC-V
- ARM
- x86

ISA acts as the interface between software instructions and processor hardware.

## ABI and RISC-V Registers

In RISC-V, ABI defines the conventional roles assigned to registers.

Some important register names and their ABI roles are:

| Register | ABI Name | Purpose |
|---|---|---|
| x1 | ra | Return address |
| x2 | sp | Stack pointer |
| x8 | s0/fp | Saved register / frame pointer |
| x10–x17 | a0–a7 | Function arguments |
| x10–x11 | a0–a1 | Return values |

These conventions help functions communicate correctly when calling and returning from other functions.

The following course screenshot shows an application binary and the use of ABI register names in its disassembly.

<img width="1900" height="996" alt="Screenshot 2026-12-14 213752" src="https://github.com/user-attachments/assets/67fdc6fd-5d0f-43c2-b325-415a63eabaac" />

**My understanding:**

- The disassembly displays machine instructions and their corresponding assembly mnemonics.
- ABI names such as `a0`, `sp`, `ra`, and `s0` identify the conventional roles of registers.
- These conventions help maintain consistency between compiled functions.

## Software-to-Hardware Flow

The course illustration helped me understand how different interfaces fit into the complete computer system.

The flow includes:

1. **Application Program:** The software used by the user.
2. **API:** Provides an interface for application-level software interaction.
3. **Operating System and Standard Libraries:** Provide system-level services and commonly used functions.
4. **ABI:** Defines binary-level conventions and system-call interaction.
5. **ISA:** Defines the instructions supported by the processor.
6. **RTL:** Describes the hardware implementation of the processor.
7. **Hardware:** Implements the processor and executes instructions.

<img width="1900" height="990" alt="Screenshot 2026-12-14 213929" src="https://github.com/user-attachments/assets/8d4a0387-39ed-4a31-afc2-923319a47de1" />

**My understanding:**

- Application programs use APIs and libraries to access required services.
- The operating system provides services through defined system interfaces.
- ABI specifies binary-level conventions used by compiled programs.
- ISA defines the instructions understood by the processor.
- RTL describes how the processor is implemented in hardware.

This helped me connect software-level concepts with processor architecture and hardware implementation.

## Key Learnings

Through this session, I understood:

- The meaning and purpose of Application Binary Interface (ABI).
- How an interface hides internal implementation details.
- The difference between API, ABI and ISA.
- How ABI defines register usage and function calling conventions.
- The importance of registers such as `a0`, `sp`, `ra`, and `s0`.
- How application software connects with the operating system and processor hardware.
- How ABI, ISA and RTL fit into the software-to-hardware system.

## Session Summary

ABI provides the conventions required for compiled software components to communicate correctly.

Understanding ABI helped me connect application-level programming with low-level processor architecture and understand how software interacts with hardware through well-defined interfaces.

---

<p align="center">
  <b>Learning RISC-V — From Software Interfaces to Hardware Implementation </b>
</p>
