# Assignment 2 – Student-ID-Based Pipelined Arithmetic Using TL-Verilog

> Designing and simulating a personalized pipelined arithmetic circuit using TL-Verilog and Makerchip.

---

## Objective

The objective of this assignment is to design a student-ID-based pipelined arithmetic circuit using TL-Verilog. The arithmetic operation, pipeline depth, and valid-control condition are determined using the selected five-digit Student ID.

## Table of Contents

1. [Student ID Selection](#1-student-id-selection)
2. [Operand Derivation](#2-operand-derivation)
3. [Assigned Arithmetic Operation](#3-assigned-arithmetic-operation)
4. [Pipeline Depth](#4-pipeline-depth)
5. [Valid-Control Condition](#5-valid-control-condition)
6. [Expected Arithmetic Result](#6-expected-arithmetic-result)
7. [Pipeline Architecture](#7-pipeline-architecture)
8. [TL-Verilog Implementation](#8-tl-verilog-implementation)
9. [Simulation Results](#9-simulation-results)
10. [Waveform Analysis](#10-waveform-analysis)
11. [Cycle-by-Cycle Explanation](#11-cycle-by-cycle-explanation)
12. [Conclusion](#12-conclusion)
13. [Questions and Answers](#13-questions-and-answers)

---

## 1. Student ID Selection

**Original Roll Number:** `24EG104D39`

According to the assignment instructions, all alphabetical characters are removed from the original Student ID.

```text
Original ID: 24EG104D39
After removing alphabets: 2410439
Selected five digits: 24104
```

**Selected Assignment ID: `24104`**

The first five numerical digits are selected in their original order.

## 2. Operand Derivation

For the selected five-digit ID:

- d₁ = 2
- d₂ = 4
- d₃ = 1
- d₄ = 0
- d₅ = 4

The arithmetic operands are calculated using the given formulas.

| Operand | Formula | Value |
|:---:|:---|:---:|
| A | 10d₁ + d₂ | 24 |
| B | d₃ | 1 |
| C | 10d₄ + d₅ | 4 |
| D | d₁ + d₂ + d₃ + d₄ + d₅ | 11 |

### Operand Calculations

**A = 10 × 2 + 4 = 24**

**B = 1**

**C = 10 × 0 + 4 = 4**

**D = 2 + 4 + 1 + 0 + 4 = 11**

## 3. Assigned Arithmetic Operation

The last digit of the selected Student ID is **4**.

According to the assignment rules, digits 4 and 5 are assigned the following arithmetic operation:

\[
Y = (A+B)*C+D
\]

Therefore, the assigned operation is:

**Addition → Multiplication → Addition**

## 4. Pipeline Depth

The second-last digit of the selected Student ID is **0**.

According to the assignment rules:

| Second-last Digit | Pipeline Depth |
|:---:|:---:|
| 0, 1, 2 | 2 Stages |
| 3, 4, 5 | 3 Stages |
| 6, 7, 8, 9 | 4 Stages |

Therefore, the required pipeline depth is:

**2 Pipeline Stages**

## 5. Valid-Control Condition

The first digit of the selected Student ID is **2**.

According to the assignment rules, digits 0, 1, and 2 require the circuit to accept input data every clock cycle.

Therefore:

```text
valid_in = 1
```

The valid signal must propagate through all pipeline stages and indicate when the output is meaningful.

## 6. Expected Arithmetic Result

The assigned arithmetic expression is:

\[
Y=(A+B)*C+D
\]

Substituting the derived operands:

\[
Y=(24+1)*4+11
\]

\[
Y=25*4+11
\]

\[
Y=100+11
\]

\[
Y=111
\]

**Expected Final Output: 111 (Decimal)**

## 7. Pipeline Architecture

The arithmetic operations are distributed across two pipeline stages.

### Stage 1 – Addition

The first stage performs the addition of operands A and B.

\[
S=A+B
\]

\[
S=24+1=25
\]

The intermediate sum is passed to the next stage.

### Stage 2 – Multiplication and Addition

The second stage performs multiplication followed by the final addition.

\[
P=S*C
\]

\[
P=25*4=100
\]

Then:

\[
Y=P+D
\]

\[
Y=100+11=111
\]

### Pipeline Flow

```text
        INPUT OPERANDS
       A=24, B=1, C=4, D=11
                |
                v
       +------------------+
       |    STAGE 1       |
       |     A + B        |
       |   24 + 1 = 25    |
       +------------------+
                |
                v
       +------------------+
       |    STAGE 2       |
       |  (S × C) + D     |
       |  (25 × 4) + 11   |
       +------------------+
                |
                v
       +------------------+
       |   OUTPUT: 111    |
       +------------------+
```

## 8. TL-Verilog Implementation

The design is implemented using TL-Verilog in the Makerchip platform.

The implementation includes:

- Two pipeline stages.
- Addition in the first stage.
- Multiplication and final addition in the second stage.
- Valid-control signal propagation.
- Appropriate signal widths for the arithmetic result.

### Source Code

The complete TL-Verilog source code is available here:
```
\m5_TLV_version 1d: tl-x.org
\m5

\SV
   m5_makerchip_module

\TLV
   $reset = *reset;

   |calc
      @0
         // Student ID: 24104
         // A = 24, B = 1, C = 4, D = 11

         $A[4:0] = 24;
         $B[4:0] = 1;
         $C[2:0] = 4;
         $D[3:0] = 11;

         // Valid input
         $valid_in = 1;

         // Stage 1: Addition
         $sum[4:0] = $A + $B;

      @1
         // Stage 2: Multiplication and addition
         $product[6:0] = $sum * $C;
         $Y[6:0] = $product + $D;

         // Valid output
         $valid_out = $valid_in;

   *passed = *cyc_cnt > 40;
   *failed = 1'b0;

\SV
   endmodule
```
## 9. Simulation Results

The design is simulated using the Makerchip platform.

The simulation is used to observe the input operands, intermediate arithmetic results, final output, and valid signals.

| Signal | Expected Decimal Value |
|:---|---:|
| A | 24 |
| B | 1 |
| C | 4 |
| D | 11 |
| sum | 25 |
| product | 100 |
| Y | 111 |
| valid_in | 1 |
| valid_out | 1 |

**Simulation Result:** The expected arithmetic output is 111.

## 10. Waveform Analysis

The Makerchip waveform provides a visual representation of the signal values during simulation.

The important signals observed are:

- Input operands: A, B, C, and D.
- Intermediate sum.
- Intermediate product.
- Final output Y.
- Input valid signal.
- Output valid signal.

### Makerchip Waveform Screenshot

<img width="1910" height="1020" alt="Screenshot 2026-12-24 204903" src="https://github.com/user-attachments/assets/4310d684-7b13-44ce-b5e7-d1779e58033e" />

### Makerchip Diagram Screenshot

<img width="1910" height="1030" alt="Screenshot 2026-12-24 205030" src="https://github.com/user-attachments/assets/ea3ff962-44e5-48b3-b9b5-3f734d5f8c86" />

**Note:** Makerchip displays multi-bit signal values in hexadecimal in the waveform viewer. The corresponding decimal values are used throughout the arithmetic calculations and explanations.

### 10.1 Understanding Hexadecimal Values in the Waveform

The Makerchip waveform viewer displays multi-bit signal values in hexadecimal (base 16) by default.

Since the arithmetic calculations in this assignment are performed and explained in decimal (base 10), the hexadecimal waveform values are converted into their corresponding decimal equivalents for easier understanding.

#### Hexadecimal-to-Decimal Conversion

| Signal | Hexadecimal Value | Decimal Value |
|:---|:---:|---:|
| A | 18 | 24 |
| B | 1 | 1 |
| C | 4 | 4 |
| D | b | 11 |
| sum | 19 | 25 |
| product | 64 | 100 |
| Y | 6f | 111 |

#### Conversion Explanation

The final output displayed in the Makerchip waveform is:

\[
Y = 6f_{16}
\]

Converting hexadecimal to decimal:

\[
6f_{16} = (6*16) + 15
\]

\[
=96+15
\]

\[
Y=111_{10}
\]

Therefore, the waveform output `6f` represents the expected decimal result **111**.

**Observation:** The hexadecimal values displayed in the Makerchip waveform match the expected decimal arithmetic results. This confirms the arithmetic output of the design.

## 11. Cycle-by-Cycle Explanation

The pipeline processes data through two stages.

| Clock Cycle | Stage 1 | Stage 2 | Output Valid |
|:---:|:---|:---|:---:|
| Cycle 1 | Sum = 25 | Pipeline filling | 0 |
| Cycle 2 | Next input sum = 25 | Product = 100, Y = 111 | 1 |
| Cycle 3 | Sum = 25 | Product = 100, Y = 111 | 1 |
| Cycle 4 | Sum = 25 | Product = 100, Y = 111 | 1 |

The valid signal must be delayed and aligned with the corresponding pipeline data. The output is considered meaningful only when `valid_out = 1`.

## 12. Conclusion

This assignment helped me understand the implementation of pipelined arithmetic circuits using TL-Verilog.

I derived the arithmetic operands from my selected Student ID, identified the assigned arithmetic operation, determined the required pipeline depth, and implemented the design using Makerchip.

The arithmetic operations were distributed across two pipeline stages to perform the required calculation.

The expected final arithmetic output is **111**.

Through this assignment, I gained practical experience in TL-Verilog, pipeline partitioning, valid-control signals, and waveform analysis.

## 13. Questions and Answers

**Q1. What is the objective of this assignment?**

The objective is to design and simulate a student-ID-based pipelined arithmetic circuit using TL-Verilog.

**Q2. How did you select your Student ID?**

I removed all alphabetical characters from my original roll number `24EG104D39` and selected the first five numerical digits in their original order, resulting in `24104`.

**Q3. How are the arithmetic operands calculated?**

The operands are calculated using the following formulas:

- A = First two digits.
- B = Middle digit.
- C = Last two digits.
- D = Sum of all five digits.

**Q4. What is the assigned arithmetic operation?**

\[
Y=(A+B)*C+D
\]

**Q5. Why are two pipeline stages used?**

The second-last digit of my selected Student ID is 0, which assigns two pipeline stages.

**Q6. What is pipelining?**

Pipelining is a technique of dividing a complex operation into multiple stages to improve hardware processing efficiency.

**Q7. What is the purpose of the valid signal?**

The valid signal indicates whether the output data is meaningful.

**Q8. What is TL-Verilog?**

TL-Verilog is an extension of Verilog that provides a convenient way to describe pipelined hardware designs.

**Q9. What is Makerchip?**

Makerchip is an online platform used to develop, simulate, and visualize hardware designs using TL-Verilog.

**Q10. What is the final expected output?**

The final expected arithmetic output is 111 in decimal.

**Q11. Why does the waveform display 6f instead of 111?**

The waveform viewer displays the output in hexadecimal. Hexadecimal `6f` is equivalent to decimal `111`.

**Q12. Why is pipeline partitioning important?**

Pipeline partitioning distributes arithmetic operations across stages, allowing data to move through the design in an organized manner.

---

**Assignment Status:** Arithmetic simulation completed; valid-signal pipeline alignment and final waveform verification are to be confirmed.

