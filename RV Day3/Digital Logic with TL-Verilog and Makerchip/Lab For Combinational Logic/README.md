# Lab Tasks: Combinational Logic Design Using TL-Verilog 

> "Every complex digital system begins with simple logic, clear design, and proper verification."

## Overview

As part of Day 03 of my RISC-V and Digital Design training, I performed a series of hands-on lab exercises using **TL-Verilog and Makerchip IDE**.

The main objective of these exercises was to understand how digital logic circuits are described using TL-Verilog, observe their generated hardware diagrams, and verify their behaviour through simulation waveforms.

I started with basic logic operations and gradually moved towards vector arithmetic, multiplexers, and a combinational calculator.

These exercises helped me connect the concepts of digital logic with their actual hardware implementation.

---

## Table of Contents

1. [Introduction to the Lab](#-introduction-to-the-lab)
2. [Inverter Implementation](#-1-inverter-implementation)
3. [Implementation of Basic Logic Gates](#-2-implementation-of-basic-logic-gates)
4. [Vector Addition](#-3-vector-addition)
5. [2-to-1 Multiplexer Implementation](#-4-2-to-1-multiplexer-implementation)
6. [32-bit Combinational Calculator](#-5-32-bit-combinational-calculator)
7. [Key Learnings](#-key-learnings)
8. [Conclusion](#-conclusion)

---

## Introduction to the Lab

In this lab, I implemented different combinational logic circuits using TL-Verilog.

I used Makerchip IDE to write the TL-Verilog code and observe the corresponding:

- **Hardware Diagram:** Represents the generated hardware structure.
- **Simulation Waveform:** Shows how input and output signals change during simulation.
- **Logic Operations:** Helps understand the relationship between inputs and outputs.

The exercises covered the following implementations:

| S.No. | Lab Exercise | Concept |
|:---:|---|---|
| 01 | Inverter | NOT operation |
| 02 | Basic Logic Gates | AND, OR, XOR and NOT |
| 03 | Vector Addition | Arithmetic on multi-bit signals |
| 04 | 2-to-1 MUX | Conditional data selection |
| 05 | Combinational Calculator | Arithmetic operations and output selection |

---

## 1. Inverter Implementation

### Objective

To implement an inverter using TL-Verilog and understand how a NOT gate produces the complement of its input.

### TL-Verilog Code

```verilog
$reset = *reset;
$out = !$in1;
```

### Explanation

The main logic expression is:

```verilog
$out = !$in1;
```

The `!` operator performs logical negation. Therefore, the output is the complement of the input.

### Truth Table

| Input | Output |
|:---:|:---:|
| 0 | 1 |
| 1 | 0 |

### Makerchip Simulation

The simulation waveform demonstrates that whenever the input changes, the output takes the opposite logical value.

<img width="1900" height="1020" alt="Screenshot 2026-12-21 200639" src="https://github.com/user-attachments/assets/18b33c4e-4e70-48bc-be99-2c45b4b190a6" />

---

## 2. Implementation of Basic Logic Gates

### Objective

To implement and understand the behaviour of four fundamental logic operations using TL-Verilog.

The following gates were implemented:

1. NOT Gate
2. AND Gate
3. OR Gate
4. XOR Gate

### TL-Verilog Code

**1. NOT Gate**

```verilog
$out = !$in1;
```

The output is the complement of the input.

**2. AND Gate**

```verilog
$out = $a && $b;
```

The output becomes 1 only when both inputs are 1.

**3. OR Gate**

```verilog
$out = $a || $b;
```

The output becomes 1 when at least one input is 1.

**4. XOR Gate**

```verilog
$out = $a ^ $b;
```

The output becomes 1 when the two inputs are different.

### Truth Tables

**NOT Gate**

| A | Y |
|:---:|:---:|
| 0 | 1 |
| 1 | 0 |

**AND, OR and XOR Gates**

| A | B | AND | OR | XOR |
|:---:|:---:|:---:|:---:|:---:|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 1 | 0 | 1 | 1 |
| 1 | 0 | 0 | 1 | 1 |
| 1 | 1 | 1 | 1 | 0 |

### Hardware Diagram

The Makerchip diagram shows the separate logic blocks generated for the NOT, AND, OR and XOR operations.

<img width="1900" height="1020" alt="Screenshot 2026-12-21 201106" src="https://github.com/user-attachments/assets/3fd26a00-13c1-4fb7-a576-f5f5f7707540" />

### Simulation Waveform

The waveform displays the changing input combinations and the corresponding outputs of the implemented logic gates.

<img width="1900" height="1030" alt="Screenshot 2026-12-21 201045" src="https://github.com/user-attachments/assets/0a1c0d09-6adc-4d1d-95ab-86dd5221009d" />

---

## 3. Vector Addition

### Objective

To understand vector signals and perform arithmetic addition on multi-bit inputs.

### TL-Verilog Code

```verilog
$out[4:0] = $in1[3:0] + $in2[3:0];
```

### Explanation

- `$in1[3:0]` represents the first 4-bit input.
- `$in2[3:0]` represents the second 4-bit input.
- `$out[4:0]` represents the 5-bit result.

A 5-bit output is used because adding two 4-bit unsigned values can produce a result that requires 5 bits.

### Example

```text
Input 1 = 1111  (15)
Input 2 = 0001  (1)

Output  = 10000 (16)
```

### Makerchip Simulation

The hardware diagram represents the two input vectors connected to an addition operation.

The waveform shows the input values and the resulting 5-bit output during simulation.

<img width="1900" height="1010" alt="Screenshot 2026-12-21 202053" src="https://github.com/user-attachments/assets/6074900e-7af6-4ae2-bc86-68a114af0466" />

---

## 4. 2-to-1 Multiplexer Implementation

### Objective

To implement a 2-to-1 multiplexer using TL-Verilog and understand how a select signal determines which input reaches the output.

### TL-Verilog Code

```verilog
$out[7:0] = $sel ? $in1[7:0] : $in2[7:0];
```

### Explanation

A 2-to-1 multiplexer has:

- Two 8-bit data inputs.
- One select input.
- One 8-bit output.

The conditional operator `?:` selects one of the two input values based on the select signal.

### Selection Table

| Select (`sel`) | Output |
|:---:|---|
| 0 | `in2[7:0]` |
| 1 | `in1[7:0]` |

### Working

- When `sel = 0`, the output receives the value of `in2`.
- When `sel = 1`, the output receives the value of `in1`.

### Makerchip Simulation

The hardware diagram illustrates the two data inputs, select signal and output connection.

The waveform demonstrates how the output changes according to the select signal while the input values vary.

<img width="1900" height="1020" alt="Screenshot 2026-12-21 202414" src="https://github.com/user-attachments/assets/b30304b0-03d7-4bff-b9a3-96f3341a2f27" />

---

## 5. 32-bit Combinational Calculator

### Objective

To implement a combinational calculator capable of performing four arithmetic operations using TL-Verilog.

The calculator performs:

1. Addition
2. Subtraction
3. Multiplication
4. Division

### TL-Verilog Code

```verilog
// Combinational Calculator

// Input Values
$val1[31:0] = $rand1[3:0];
$val2[31:0] = $rand2[3:0];

// Operation Selection
$op[1:0] = *cyc_cnt[1:0];

// Arithmetic Operations
$sum[31:0]  = $val1 + $val2;
$diff[31:0] = $val1 - $val2;
$prod[31:0] = $val1 * $val2;
$quot[31:0] = ($val2 != 0) ? ($val1 / $val2) : 0;

// Output Selection
$out[31:0] =
    ($op == 2'b00) ? $sum  :
    ($op == 2'b01) ? $diff :
    ($op == 2'b10) ? $prod :
                     $quot;
```

### Explanation

**1. Input Values**

Two input values are generated using random signals and assigned to 32-bit signals.

```verilog
$val1[31:0] = $rand1[3:0];
$val2[31:0] = $rand2[3:0];
```

**2. Operation Selection**

```verilog
$op[1:0] = *cyc_cnt[1:0];
```

The two-bit operation signal selects the arithmetic operation.

**3. Arithmetic Operations**

Four arithmetic expressions calculate the sum, difference, product and quotient.

**4. Output Selection**

A chain of conditional operators selects the required arithmetic result according to the operation code.

### Operation Selection Table

| Operation Code | Operation | Output |
|:---:|---|---|
| `00` | Addition | Sum |
| `01` | Subtraction | Difference |
| `10` | Multiplication | Product |
| `11` | Division | Quotient |

The division expression also checks whether the second input is non-zero before performing division.

### Hardware Diagram and Simulation Waveform

The generated hardware diagram shows the input signals, arithmetic operation blocks and output selection logic.

The waveform helps observe the input values, operation selection and calculated outputs during simulation.

<img width="1900" height="1031" alt="Screenshot 2026-12-21 204118" src="https://github.com/user-attachments/assets/94325240-00a0-4c7f-a410-f7424a67424b" />

---

## Key Learnings

Through these lab exercises, I gained practical understanding of the following concepts:

- Implementing basic digital logic operations using TL-Verilog.
- Understanding the relationship between inputs and outputs of logic gates.
- Working with multi-bit vector signals.
- Performing arithmetic operations on vector inputs.
- Understanding the working of a 2-to-1 multiplexer.
- Using conditional operators for data selection.
- Implementing multiple arithmetic operations in a combinational calculator.
- Understanding how TL-Verilog code translates into hardware diagrams.
- Observing signal transitions and verifying circuit behaviour using simulation waveforms.
- Connecting RTL-level descriptions with their corresponding hardware structures.

---

## Conclusion

These Day 03 lab exercises provided me with hands-on experience in designing and simulating combinational digital circuits using TL-Verilog and Makerchip.

Starting from a simple inverter, I progressed through basic logic gates, vector addition, multiplexer implementation and a 32-bit combinational calculator.

By observing both the generated hardware diagrams and simulation waveforms, I developed a better understanding of how digital logic is represented and verified at the hardware level.

This practical experience strengthened my foundation in digital design and prepared me for more advanced concepts in processor design and RISC-V architecture.

