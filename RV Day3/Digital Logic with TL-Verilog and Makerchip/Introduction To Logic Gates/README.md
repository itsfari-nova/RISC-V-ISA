# Introduction to Logic Gates

> "Every digital system begins with simple logic operations that work together to build complex circuits."

## Overview

In this section, I learned about the fundamental building blocks of digital electronics: **Logic Gates**. Logic gates perform operations on binary inputs (0 and 1) and produce a binary output based on a specific logical condition.

I also explored Boolean operators, combinational circuits, and the working principle of adders. These concepts help me understand how digital systems perform arithmetic and logical operations at the hardware level.

---

## 1. Logic Gates

Logic gates are the basic building blocks of digital circuits. They accept one or more binary inputs and generate a single binary output.

The main logic gates covered in this section are:

| Logic Gate | Function | Boolean Expression |
|---|---|---|
| NOT | Produces the complement of the input | \(X = \overline{A}\) |
| AND | Output is 1 when both inputs are 1 | \(X = A \cdot B\) |
| OR | Output is 1 when at least one input is 1 | \(X = A + B\) |
| XOR | Output is 1 when inputs are different | \(X = A \oplus B\) |
| NAND | Complement of AND operation | \(X = \overline{A \cdot B}\) |
| NOR | Complement of OR operation | \(X = \overline{A + B}\) |
| XNOR | Complement of XOR operation | \(X = \overline{A \oplus B}\) |

### Truth Tables

Truth tables describe the output of a logic gate for every possible combination of its inputs.

For example, the AND gate produces 1 only when both inputs are 1, whereas the XOR gate produces 1 when the two inputs are different.

<img width="1690" height="980" alt="Screenshot 2026-12-20 191459" src="https://github.com/user-attachments/assets/d082e33f-8849-4a9f-8a09-96168414bd9c" />

*Figure 1: Symbols and truth tables of the seven basic logic gates.*

### Key Learning

- Logic gates operate using binary values.
- NOT is a single-input gate.
- AND, OR, XOR, NAND, NOR, and XNOR are commonly represented with two inputs.
- NAND and NOR are universal gates because they can be used to construct other logic functions.

---

## 2. Boolean Operators and Verilog Representation

Boolean algebra provides a mathematical way to represent and simplify logical expressions.

I learned how Boolean operations are represented in mathematical notation and Verilog.

| Operation | Boolean Expression | Verilog Bitwise Operator |
|---|---|---|
| NOT | \(\overline{A}\) | `~A` |
| AND | \(A \cdot B\) | `A & B` |
| OR | \(A + B\) | `A | B` |
| XOR | \(A \oplus B\) | `A ^ B` |
| NAND | \(\overline{A \cdot B}\) | `~(A & B)` |
| NOR | \(\overline{A + B}\) | `~(A | B)` |
| XNOR | \(\overline{A \oplus B}\) | `~(A ^ B)` |

### Important Verilog Operators

Verilog supports both bitwise and logical operators:

- `~`, `&`, `|`, `^` are bitwise operators.
- `!`, `&&`, `||` are logical operators.

For single-bit inputs, their results correspond to the same basic logical operations.

<img width="1280" height="950" alt="Screenshot 2026-12-20 191635" src="https://github.com/user-attachments/assets/102b9784-ea8a-40b9-81f6-c0af199bd2a7" />

*Figure 2: Boolean algebra expressions, Verilog operators, and corresponding logic gate symbols.*

### Key Learning

Understanding Boolean expressions and their Verilog representation helps me translate logical functions into RTL code.

---

## 3. Combinational Circuits

A combinational circuit is a digital circuit in which the output depends only on the present input values.

It does not store previous input values or use memory elements.

### Characteristics

- Output depends on current inputs.
- No memory or storage elements are required.
- No clock is needed for its basic operation.
- Logic gates are connected to implement the required Boolean functions.

Examples include adders, subtractors, multiplexers, and decoders.

---

## 4. Adders

An adder is a combinational circuit used to perform binary addition.

The main types of adders are:

- Half Adder
- Full Adder

### 4.1 Full Adder

A Full Adder is a combinational circuit that adds three one-bit inputs:

- `A` – First input bit
- `B` – Second input bit
- `Cin` – Carry input from the previous stage

It produces two outputs:

- `S` – Sum
- `Cout` – Carry output

The Boolean expressions are:

**Sum:**

\[
S = A \oplus B \oplus C_{in}
\]

**Carry Output:**

\[
C_{out} = (A \cdot B) + ((A \oplus B) \cdot C_{in})
\]

A Full Adder can be implemented using two XOR gates, two AND gates, and one OR gate.

<img width="1530" height="1000" alt="Screenshot 2026-12-20 191530" src="https://github.com/user-attachments/assets/8c48ee52-534c-476c-a825-5c04a04b8842" />

*Figure 3: Full Adder implementation using XOR, AND, and OR gates.*

### Example: Full Adder Operation

Consider the following input values:

\[
A=1,\quad B=1,\quad C_{in}=1
\]

First, calculate the sum:

\[
S = 1 \oplus 1 \oplus 1 = 1
\]

Next, calculate the carry:

\[
C_{out} = (1 \cdot 1) + ((1 \oplus 1)\cdot 1)
\]

\[
C_{out} = 1 + 0 = 1
\]

Therefore:

- Sum = 1
- Carry Output = 1

The binary addition is:

\[
1+1+1=11_2
\]

This means the result is represented by a carry bit of 1 and a sum bit of 1.

---

### 4.2 Multi-Bit Addition Using Full Adders

To perform addition of binary numbers containing multiple bits, multiple Full Adders can be connected together.

The carry output of one Full Adder is connected to the carry input of the next Full Adder.

This arrangement is known as a **Ripple Carry Adder**.

<img width="1600" height="960" alt="Screenshot 2026-12-20 191553" src="https://github.com/user-attachments/assets/76cc73fb-f145-465a-b2ab-2c7c6d743399" />

*Figure 4: Multiple Full Adders connected to perform multi-bit binary addition.*

### Key Learning

- A Full Adder adds three input bits.
- It produces a Sum and a Carry output.
- Multiple Full Adders can be connected to perform multi-bit addition.
- Carry propagates from one stage to the next.

---

## 5. Adder Implementation Example

The course material also presents an example related to the physical implementation of an adder.

<img width="1560" height="930" alt="Screenshot 2026-12-20 191616" src="https://github.com/user-attachments/assets/51e98f38-5d72-4a1a-81bb-a91b068d573b" />

*Figure 5: Physical implementation example shown in the course material.*

This helped me connect the concept of an adder with its implementation beyond the Boolean expressions and logic-gate diagrams.

---

## 6. Key Takeaways

Through this section, I understood:

- The purpose and working of the seven basic logic gates.
- How truth tables describe the behaviour of logic gates.
- How Boolean algebra represents digital logic operations.
- How Boolean operators are written in Verilog.
- The difference between bitwise and logical operators.
- The working principle of combinational circuits.
- How a Full Adder performs binary addition.
- How multiple Full Adders are connected to form a Ripple Carry Adder.

---

## Conclusion

This section helped me understand how simple logic gates form the foundation of digital circuits. I learned how Boolean expressions can be represented using Verilog operators and how individual gates can be combined to design useful combinational circuits such as Full Adders.

These fundamentals are important for progressing towards RTL design and understanding how digital hardware is described and implemented.
