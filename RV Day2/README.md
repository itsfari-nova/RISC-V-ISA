# RV Day 2 – Application Binary Interface (ABI)

> "Understanding how software communicates with hardware begins with understanding the interfaces that connect them."

Welcome to my **RISC-V Day 2** learning repository! This section documents my understanding of the Application Binary Interface (ABI), its importance in computer systems, and how software components communicate at the binary level.

During this session, I explored the relationship between application software, operating systems, processor architecture, and hardware through the concept of ABI.

## Day 2 – Learning Overview

My Day 2 learning is organized under the following major topic:

## 1. Application Binary Interface (ABI)

**Folder:** [`Application Binary interface (ABI)`](./Application%20Binary%20interface%20(ABI)/)

In this section, I learned about the Application Binary Interface and how it defines the conventions that allow compiled programs and system-level software to communicate correctly.

### Topics Covered

- Introduction to Application Binary Interface (ABI).
- Understanding the purpose of an interface.
- ABI in computer systems.
- Difference between API, ABI and ISA.
- ABI register conventions in RISC-V.
- Function arguments and return values.
- Register usage and calling conventions.
- Relationship between software and hardware.
- Memory allocation for double words.

### Subtopics

#### 1.1 Introduction to ABI

[Introduction To ABI](./Application%20Binary%20interface%20(ABI)/Introduction%20To%20ABI/)

In this topic, I learned:

- What Application Binary Interface (ABI) means.
- Why ABI is required in computer systems.
- How interfaces hide internal implementation details.
- Differences between API, ABI and ISA.
- How RISC-V ABI assigns conventional roles to registers.
- The purpose of registers such as `ra`, `sp`, `a0`, `a1` and `s0`.
- How ABI connects application software with processor architecture.

#### 1.2 Memory Allocation for Double Words

[Memory Allocation For Double Words](./Application%20Binary%20interface%20(ABI)/Memory%20Allocation%20For%20Double%20Words/)

In this topic, I explore how double-word data is represented and allocated in memory.

Key areas include:

- Understanding double-word data.
- Memory allocation and storage.
- Memory addresses and data organization.
- Understanding how larger data values occupy memory locations.

---

## Overall Key Learnings

Through Day 2 of the RISC-V course, I developed an understanding of:

1. The meaning and purpose of Application Binary Interface (ABI).
2. How interfaces allow different software components to communicate.
3. The differences between API, ABI and ISA.
4. How ABI defines register usage and function calling conventions.
5. The conventional roles of RISC-V registers.
6. How application software interacts with system-level software.
7. The relationship between ABI, ISA and processor hardware.
8. The concepts involved in memory allocation for double words.

## 🧠 My Overall Understanding

Day 2 helped me understand how software components communicate with each other through well-defined interfaces.

I learned that ABI plays an important role in connecting compiled applications with the operating system and other system-level components. I also understood how RISC-V register conventions help functions communicate and how ABI differs from API and ISA.

The memory allocation topic further introduces how data is organized and stored in memory.

These concepts help me build a stronger foundation in RISC-V architecture and low-level computer system operation.

---

**Course:** RISC-V ISA and GNU Compiler Toolchain  
**Session:** Day 2  
**Learning Focus:** Application Binary Interface (ABI), RISC-V Register Conventions and Memory Allocation

---

<p align="center">
  <b>Learning RISC-V — Connecting Software, Interfaces and Hardware </b>
</p>
