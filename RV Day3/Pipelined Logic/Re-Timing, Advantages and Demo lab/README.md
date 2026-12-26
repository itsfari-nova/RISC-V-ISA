# Pipelined Logic Using TL-Verilog

> "Pipelining transforms complex hardware computations into efficient, stage-based operations."

## Table of Contents

1. [Introduction](#1-introduction)
2. [A Simple Pipeline](#2-a-simple-pipeline)
3. [Timing Abstraction](#3-timing-abstraction)
4. [Pipeline Implementation Using TL-Verilog](#4-pipeline-implementation-using-tl-verilog)
5. [SystemVerilog vs. TL-Verilog](#5-systemverilog-vs-tl-verilog)
6. [Retiming – Easy and Safe](#6-retiming--easy-and-safe)
7. [High-Frequency Design](#7-high-frequency-design)
8. [Identifiers and Types](#8-identifiers-and-types)
9. [Fibonacci Series in a Pipeline](#9-fibonacci-series-in-a-pipeline)
10. [Lab: Pipeline](#10-lab-pipeline)
11. [Key Learnings](#11-key-learnings)
12. [Conclusion](#12-conclusion)

---

## 1. Introduction

In this session, I explored **Pipelined Logic** using TL-Verilog and Makerchip.

Pipelining is an important concept in digital hardware design. It involves dividing a complex computation into smaller stages so that each stage performs a specific part of the overall operation.

Instead of executing all operations within one long combinational path, the computation is distributed across multiple clock cycles using pipeline stages.

The session covered:
- Fundamentals of pipelining.
- Timing abstraction in TL-Verilog.
- Pipeline implementation using arithmetic operations.
- Comparison between SystemVerilog and TL-Verilog.
- Retiming and high-frequency design.
- Identifiers and types in TL-Verilog.
- Fibonacci series implementation.
- Practical pipeline design using Makerchip.

## 2. A Simple Pipeline

The session begins with a simple example based on **Pythagoras's Theorem**.

Pythagoras's Theorem calculates the hypotenuse of a right-angled triangle using the formula:

\[
c = \sqrt{a^2+b^2}
\]

Where:

- `a` represents the base of the triangle.
- `b` represents the perpendicular.
- `c` represents the hypotenuse.

### Hardware Implementation

The calculation consists of three main operations:

1. Squaring the input values `a` and `b`.
2. Adding the squared values.
3. Calculating the square root of the sum.

<img width="1580" height="900" alt="Screenshot 2026-12-25 121754" src="https://github.com/user-attachments/assets/92d6cc57-221c-4b8e-8ed6-5ddf10cff525" />

### Understanding the Pipeline

The calculation is distributed across three stages:

| Stage | Operation | Description |
|:---:|---|---|
| 1 | Squaring | Calculate \(a^2\) and \(b^2\). |
| 2 | Addition | Calculate \(a^2+b^2\). |
| 3 | Square Root | Calculate \(\sqrt{a^2+b^2}\). |

This example demonstrates how a single complex arithmetic expression can be divided into multiple pipeline stages.

## 3. Timing Abstraction

**Timing abstraction** is a key feature of TL-Verilog that allows the designer to describe hardware operations according to their pipeline stages.

In the Pythagoras example, the operations are distributed across three stages.

### RTL Representation

The RTL diagram illustrates how flip-flops separate the different stages of the computation.

<img width="1510" height="900" alt="Screenshot 2026-12-25 121909" src="https://github.com/user-attachments/assets/6b433754-f1eb-40aa-80dc-a24a67e05600" />

### Pipeline Stages

- **Stage 1:** The input values are squared.
- **Stage 2:** The squared values are added.
- **Stage 3:** The square root of the sum is calculated.

### Important Concept

In TL-Verilog, flip-flops and staged signals are implied from the timing context.

This means that the designer can describe the intended pipeline stages without manually specifying every flip-flop connection.

## 4. Pipeline Implementation Using TL-Verilog

The Pythagoras calculation is implemented using TL-Verilog within a pipeline named `calc`.

### TL-Verilog Code

```tlv
|calc
   @1
      $aa_sq[31:0] = $aa * $aa;
      $bb_sq[31:0] = $bb * $bb;

   @2
      $cc_sq[31:0] = $aa_sq + $bb_sq;

   @3
      $cc[31:0] = sqrt($cc_sq);
```

### Code Explanation

| Code | Explanation |
|---|---|
| `|calc` | Defines the calculation pipeline. |
| `@1` | Specifies the first pipeline stage. |
| `$aa_sq` | Stores the square of input `aa`. |
| `$bb_sq` | Stores the square of input `bb`. |
| `@2` | Specifies the second pipeline stage. |
| `$cc_sq` | Stores the sum of the squared values. |
| `@3` | Specifies the third pipeline stage. |
| `$cc` | Stores the final square-root result. |

### Understanding the Implementation

The first stage performs multiplication, the second stage performs addition, and the third stage calculates the square root.

<img width="1341" height="410" alt="Screenshot 2026-12-25 191212" src="https://github.com/user-attachments/assets/05da31b3-5f4d-430c-bbb6-bf93ccefdc9c" />

This demonstrates how TL-Verilog uses timing annotations to describe a multi-stage arithmetic pipeline.

## 5. SystemVerilog vs. TL-Verilog

The session introduced a comparison between **SystemVerilog and TL-Verilog** for implementing pipelined hardware.

Both languages can describe hardware pipelines, but they differ in how pipeline timing and register connections are expressed.

### SystemVerilog

In SystemVerilog:

- Intermediate signals are explicitly declared.
- Pipeline registers are manually managed.
- Sequential logic is generally described using clocked blocks such as `always_ff`.
- The designer needs to manage signal connections across clock cycles.

### TL-Verilog

In TL-Verilog:

- Pipeline stages are represented using timing annotations such as `@1`, `@2`, and `@3`.
- Staged signals are expressed within the pipeline.
- Pipeline timing is represented more concisely.
- Flip-flops are implied from the timing context.

<img width="1760" height="900" alt="Screenshot 2026-12-25 122133" src="https://github.com/user-attachments/assets/ba8dbb99-6fe3-4d01-a84c-a25a8f9e2d56" />

### Comparison

| Feature | SystemVerilog | TL-Verilog |
|---|---|---|
| Signal declaration | Explicit | Pipeline-based signal declaration |
| Pipeline registers | Explicitly managed | Implied through timing abstraction |
| Stage representation | Clocked logic and registers | Timing annotations |
| Coding style | More explicit | More concise for pipelines |
| Timing description | Managed through RTL structure | Expressed using pipeline stages |

The comparison in the session highlights how TL-Verilog simplifies the description of pipelined hardware.

## 6. Retiming – Easy and Safe

**Retiming** involves changing the placement of pipeline stages to improve the timing characteristics of a hardware design.

The session demonstrates how pipeline stages can be redistributed while maintaining the intended functionality.

### Before and After Retiming

<img width="1570" height="550" alt="Screenshot 2026-12-25 191354" src="https://github.com/user-attachments/assets/81c26cba-38ce-4fa1-9f7b-856e8daa7111" />

### Understanding the Diagram

The diagram compares two different arrangements of the same computation.

- The original design distributes operations across the existing stages.
- The retimed design changes the placement of staging points.
- The computation is reorganized without changing its intended behavior.

### Important Observation

**Staging is a physical attribute and has no impact on the intended functional behavior.**

Retiming helps organize the placement of pipeline registers and can improve timing performance.

## 7. High-Frequency Design

Clock frequency determines how frequently a synchronous digital circuit can perform its operations.

A pipeline helps improve the achievable clock frequency by dividing a long combinational path into smaller stages.

### Pipeline and Clock Signal

<img width="1238" height="520" alt="Screenshot 2026-12-25 191441" src="https://github.com/user-attachments/assets/6529dc7b-b2e4-4acd-a98f-a52e11abfbec" />

### Understanding the Diagram

The diagram illustrates two pipeline arrangements:

- A design with fewer pipeline stages.
- A design with additional staging points.

The clock waveform represents the timing of the sequential operations.

By distributing combinational logic across multiple stages, the amount of logic handled within an individual stage can be reduced.

This can help achieve higher operating frequencies, depending on the logic delay and timing constraints.

## 8. Identifiers and Types

Identifiers are names used to represent signals in TL-Verilog.

The type of an identifier is determined by its symbol prefix and case/delimitation style.

### Structure of an Identifier

An identifier consists of:

- Symbol prefix.
- Tokens.
- Delimitation style.

For example:

```tlv
$pipe_signal
```

Here, `$` is the symbol prefix and `pipe_signal` is the identifier.

### Types of Identifiers

The session introduces the following identifier styles:

| Identifier Style | Description | Example |
|---|---|---|
| Lowercase | Pipe signal | `$lower_case` |
| CamelCase | State signal | `$CamelCase` |
| UPPER_CASE | Keyword signal | `$UPPER_CASE` |

### Identifier Naming Rules

- The first token must start with two alphabetic characters.
- Numbers terminate tokens after alphabetic characters.
- The naming style helps distinguish different types of signals.

Examples from the session:

```tlv
$base64_value
$bad_name_5
```

The session also introduces numeric identifiers.

### Numeric Identifiers

```tlv
>>1
```

This represents an ahead-by-one reference in the pipeline context.

Understanding identifier conventions is important for writing readable and correctly structured TL-Verilog code.

## 9. Fibonacci Series in a Pipeline

The Fibonacci series is used as another example to understand sequential computation using pipeline logic.

In the Fibonacci series, each new number is calculated by adding the previous two numbers.

### Fibonacci Sequence

\[
1,\ 1,\ 2,\ 3,\ 5,\ 8,\ 13,\ 21,\ldots
\]

### TL-Verilog Implementation

The session presents the following code:

```tlv
|fib
   @1
      $num[31:0] = *reset ? 1 : (>>1$num + >>2$num);
```

### Code Explanation

| Expression | Description |
|---|---|
| `|fib` | Defines the Fibonacci pipeline. |
| `@1` | Specifies the pipeline stage. |
| `$num[31:0]` | Defines a 32-bit Fibonacci signal. |
| `*reset` | Initializes the sequence. |
| `>>1$num` | Refers to the value ahead by one pipeline position. |
| `>>2$num` | Refers to the value ahead by two pipeline positions. |
| `+` | Adds the two referenced values. |

The reset condition initializes the sequence to `1`. Otherwise, the next value is generated using the addition of the two previous Fibonacci values.

<img width="1230" height="720" alt="Screenshot 2026-12-25 191558" src="https://github.com/user-attachments/assets/d1082f9f-e624-4f1f-9cfb-d22848b7ba16" />

### Key Observation

This example demonstrates how TL-Verilog supports sequential computations using pipeline references and reset logic.

## 10. Lab: Pipeline

### Objective

The objective of this lab is to implement a pipelined error-detection logic using TL-Verilog. Multiple error conditions are combined using OR (`||`) operations at different pipeline stages.

### Error Conditions

The design considers four error-condition signals:

- `$bad_input` – Represents an invalid input condition.
- `$illegal_op` – Represents an illegal operation.
- `$over_flow` – Represents an overflow condition.
- `$div_by_zero` – Represents a division-by-zero condition.

These signals are intentionally left unassigned, as instructed in the lab.

### Pipeline Implementation

The OR operations are distributed across three stages of the pipeline:

| Pipeline Stage | Operation | Output |
|:---:|---|:---:|
| `@1` | `$bad_input || $illegal_op` | `$err1` |
| `@3` | `$err1 || $over_flow` | `$err2` |
| `@6` | `$err2 || $div_by_zero` | `$err3` |

### TL-Verilog Code

```tlv
|comp
   @1
      $err1 = $bad_input || $illegal_op;

   @3
      $err2 = $err1 || $over_flow;

   @6
      $err3 = $err2 || $div_by_zero;
```

### Pipeline Architecture

The computation is distributed across six pipeline stages (`@0` to `@6`).

1. **Stage @1:** The first two error conditions are combined using OR logic to generate `$err1`.
2. **Stage @3:** The intermediate result `$err1` is combined with `$over_flow` to generate `$err2`.
3. **Stage @6:** The intermediate result `$err2` is combined with `$div_by_zero` to generate the final error signal `$err3`.

### Simulation and Visualization

The design was compiled and visualized successfully in Makerchip.

The generated diagram shows:
- Four error-condition inputs.
- Three OR operations at the specified pipeline stages.
- Intermediate signals `$err1` and `$err2`.
- Final output signal `$err3`.

The waveform displays the input conditions and the corresponding intermediate and final error signals over time.

<img width="1918" height="1020" alt="Screenshot 2026-12-26 082057" src="https://github.com/user-attachments/assets/7da3af3b-6695-4101-8aae-2634a9270542" />

### Learnings

- Understood how to distribute logic across multiple pipeline stages.
- Learned to use the logical OR (`||`) operator in TL-Verilog.
- Understood how intermediate signals carry results between pipeline stages.
- Explored how Makerchip represents pipeline logic through diagrams and waveforms.

## 11. Key Learnings

Through this session, I learned:

- The fundamentals of pipelined logic in digital design.
- How complex arithmetic operations can be divided into multiple pipeline stages.
- How Pythagoras's Theorem can be implemented using a three-stage pipeline.
- The concept of timing abstraction in TL-Verilog.
- How pipeline stages and flip-flops are represented.
- The differences between SystemVerilog and TL-Verilog pipeline descriptions.
- The concept of retiming and its importance in timing optimization.
- How pipelining supports high-frequency hardware design.
- Identifier naming conventions and types in TL-Verilog.
- How ahead-by references are used in pipeline computations.
- How to implement a Fibonacci sequence using pipeline logic.
- How multiple error conditions can be combined using OR operations.

## 12. Conclusion

This session helped me understand the importance of pipelining in digital hardware design and how TL-Verilog simplifies the representation of sequential computations.

By studying arithmetic pipelines, timing abstraction, retiming, identifier conventions, and the Fibonacci series, I gained a better understanding of how hardware operations are distributed across multiple stages.

The practical pipeline lab provides an opportunity to apply these concepts using Makerchip and strengthen my understanding of pipeline-based hardware design.
