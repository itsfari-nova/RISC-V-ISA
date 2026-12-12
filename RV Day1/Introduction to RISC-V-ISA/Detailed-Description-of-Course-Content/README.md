
# Detailed Description of Course Content • RISC-V ISA

> "Understanding how high-level programs are translated into processor instructions is the foundation of computer architecture."

## Introduction

In this session, I explored how basic C programs are translated into RISC-V assembly instructions. I started with simple integer arithmetic operations and then studied the corresponding assembly output.

I also learned about RISC-V pseudo-instructions, base integer instructions, instruction-set extensions, the Application Binary Interface (ABI), memory allocation and the stack pointer.

## Explore This Session

- [1. Basic Integer Operations in C](#1-basic-integer-operations-in-c)
- [2. Understanding Assembly Output](#2-understanding-assembly-output)
- [3. RISC-V Pseudo-Instructions](#3-risc-v-pseudo-instructions)
- [4. Base Integer Instructions – RV64I](#4-base-integer-instructions--rv64i)
- [5. Multiplication Extension – RV64M](#5-multiplication-extension--rv64m)
- [6. Floating-Point Extensions – RV64F and RV64D](#6-floating-point-extensions--rv64f-and-rv64d)
- [7. Application Binary Interface (ABI)](#7-application-binary-interface-abi)
- [8. Memory Allocation and Stack Pointer](#8-memory-allocation-and-stack-pointer)
- [9. Key Learnings](#9-key-learnings)

---

## 1. Basic Integer Operations in C

I started by looking at simple C programs that perform integer arithmetic operations.

The session covered:

- Integer addition
- Integer multiplication
- Integer division

### Integer Addition

The program accepts two integer values, adds them and displays the result.

```c
#include <stdio.h>

int main()
{
    int num1, num2;
    register int sum;

    printf("\nEnter the Number 1 : ");
    scanf("%d", &num1);

    printf("\nEnter the Number 2 : ");
    scanf("%d", &num2);

    sum = num1 + num2;

    printf("\nSum of Numbers : %d", sum);
    printf("\n");

    return 0;
}
```

### Integer Multiplication and Division

The next program performs multiplication and division on two integer values.

```c
#include <stdio.h>

int main()
{
    int num1, num2;
    register int mul, div;

    printf("\nEnter the Number 1 : ");
    scanf("%d", &num1);

    printf("\nEnter the Number 2 : ");
    scanf("%d", &num2);

    mul = num1 * num2;
    div = num1 / num2;

    printf("\nInt multiplication of Numbers : %d", mul);
    printf("\nInt division of Numbers : %d", div);
    printf("\n");

    return 0;
}
```

These examples helped me understand the basic arithmetic operations that can be represented using processor instructions.

<img width="1900" height="1070" alt="Screenshot 2026-12-12 191925" src="https://github.com/user-attachments/assets/c5a4e9a6-38a9-4cfd-a133-e7cfe7bdcbfa" />

---

## 2. Understanding Assembly Output

After understanding the C programs, I explored their corresponding RISC-V assembly output.

The compiler translates high-level C statements into lower-level instructions that can be understood by the processor.

The assembly output contains:

- Instruction addresses
- Machine-code representations
- Assembly mnemonics
- Register operands and immediate values

For example, instructions such as `addi`, `mv`, `sd`, `lui` and `jalr` appear in the generated assembly output.

I observed that the assembly output contains both actual instructions and pseudo-instructions.

---

## 3. RISC-V Pseudo-Instructions

A pseudo-instruction is an assembly-language convenience that represents one or more actual RISC-V instructions.

Pseudo-instructions make assembly programs easier to write and understand. The assembler translates them into supported base instructions.

Some examples are:

| Pseudo-instruction | Purpose |
|---|---|
| `mv` | Copies a value from one register to another |
| `li` | Loads an immediate value into a register |
| `ret` | Returns from a function |
| `nop` | Performs no operation |

For example:

```asm
mv a0, a1
```

The `mv` pseudo-instruction can be represented using:

```asm
addi a0, a1, 0
```

Similarly:

```asm
ret
```

Can be represented using:

```asm
jalr x0, ra, 0
```

The assembler performs these translations while generating machine instructions.

<img width="1900" height="1070" alt="Screenshot 2026-12-12 191955" src="https://github.com/user-attachments/assets/4513481b-bb13-4dd5-874a-fce343c57e04" />

---

## 4. Base Integer Instructions – RV64I

RV64I is the base integer instruction set for a 64-bit RISC-V architecture.

It provides the fundamental integer instructions required for general-purpose processing.

These instructions support operations such as:

- Integer arithmetic
- Logical operations
- Data transfer between registers and memory
- Control flow
- Comparisons and branching

The assembly output shown in the session includes instructions such as `addi`, `lui`, `auipc`, `jalr`, `lw`, `ld` and `sd`.

The base integer instruction set provides the foundation for additional RISC-V extensions.

<img width="1900" height="1070" alt="Screenshot 2026-12-12 192018" src="https://github.com/user-attachments/assets/450740d7-59a9-4435-a00a-fb49926bf2fe" />

---

## 5. Multiplication Extension – RV64M

The M extension adds integer multiplication and division instructions to the RISC-V base integer instruction set.

The session introduced the RV64M extension and showed how multiplication and division operations appear in the generated assembly.

Some instructions associated with this extension include:

| Instruction | Operation |
|---|---|
| `mul` | Integer multiplication |
| `div` | Signed integer division |
| `divu` | Unsigned integer division |
| `rem` | Signed remainder |
| `remu` | Unsigned remainder |

The M extension provides additional arithmetic capabilities beyond the base RV64I instruction set.

<img width="1900" height="1070" alt="Screenshot 2026-12-12 192044" src="https://github.com/user-attachments/assets/58460167-d541-4f91-884b-af3fb846d48a" />

---

## 6. Floating-Point Extensions – RV64F and RV64D

I also explored the floating-point instruction-set extensions.

RISC-V provides separate extensions for single-precision and double-precision floating-point operations.

### RV64F – Single-Precision Floating Point

The F extension supports single-precision floating-point operations.

Examples of related instructions include:

- `flw` – Loads a floating-point value from memory.
- `fsw` – Stores a floating-point value to memory.
- `fadd.s` – Performs single-precision floating-point addition.

### RV64D – Double-Precision Floating Point

The D extension supports double-precision floating-point operations.

Examples include:

- `fld` – Loads a double-precision floating-point value from memory.
- `fsd` – Stores a double-precision floating-point value to memory.
- `fadd.d` – Performs double-precision floating-point addition.

These extensions allow RISC-V processors to perform floating-point calculations.

<img width="1900" height="1070" alt="Screenshot 2026-12-12 192116" src="https://github.com/user-attachments/assets/7617626e-7e51-47eb-8df6-32018eb193d6" />

---

## 7. Application Binary Interface (ABI)

The Application Binary Interface (ABI) defines the conventions that allow separately compiled software components to work together.

It provides rules for communication between functions and compiled programs.

The ABI includes conventions related to:

- Register usage
- Function arguments
- Return values
- Function calls
- Stack usage
- Memory alignment

In RISC-V, registers such as `a0` and `a1` are commonly used for function arguments and return values.

The ABI helps maintain compatibility between compiled software components.

<img width="1900" height="1070" alt="Screenshot 2026-12-12 192144" src="https://github.com/user-attachments/assets/f86feb33-a7a8-479d-9edc-31f3be795676" />

---

## 8. Memory Allocation and Stack Pointer

Another important topic covered in this session was memory allocation and the stack pointer.

The stack is a memory area used during function execution. It stores information such as local variables, saved registers and function-related data.

The stack pointer (`sp`) is the register used to track the current top of the stack.

In RISC-V:

- `sp` represents the stack pointer register (`x2`).
- The stack is used to manage function calls and local data.
- Instructions such as `addi`, `sd` and `ld` can be used when managing stack space and saving or restoring data.

For example:

```asm
addi sp, sp, -32
```

This adjusts the stack pointer to allocate 32 bytes of stack space.

```asm
addi sp, sp, 32
```

This restores the stack pointer by 32 bytes.

The assembly output helped me observe how stack allocation and register saving are represented in RISC-V instructions.

<img width="1900" height="1070" alt="Screenshot 2026-12-12 192209" src="https://github.com/user-attachments/assets/b38d5293-b861-47a8-b1a3-4def898fe013" />

---

## 9. Key Learnings

Through this session, I understood:

- How basic C programs perform integer arithmetic operations.
- How C programs are translated into RISC-V assembly instructions.
- How to identify instruction addresses, machine code and assembly mnemonics.
- The purpose of pseudo-instructions and how the assembler translates them.
- The role of the RV64I base integer instruction set.
- The purpose of the RV64M multiplication and division extension.
- The difference between RV64F and RV64D floating-point extensions.
- The importance of the Application Binary Interface (ABI).
- How memory allocation and the stack pointer are used during function execution.

---

## Session Summary

This session helped me connect high-level C programming with the underlying RISC-V instruction set.

By examining assembly output, I learned how arithmetic operations, pseudo-instructions, instruction-set extensions, ABI conventions and stack management are represented at the processor level.

It gave me a better understanding of how software interacts with the RISC-V architecture.

---

<p align="center">
  <i>Learning RISC-V, one instruction at a time!</i>
</p>

