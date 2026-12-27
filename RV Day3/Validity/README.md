# Validity in TL-Verilog

## Table of Contents

1. [Introduction](#introduction)
2. [Understanding Validity](#understanding-validity)
3. [Clock Gating](#clock-gating)
4. [Lab 1: 2-Cycle Calculator with Validity](#lab-1-2-cycle-calculator-with-validity)
5. [Lab 2: Calculator with Single-Value Memory](#lab-2-calculator-with-single-value-memory)
6. [Key Learnings](#key-learnings)

---

## Introduction

In this session, I explored the concept of **Validity in TL-Verilog** and understood how valid signals are used to control the flow of data through a pipeline.

I also learned about clock gating and implemented two practical calculator designs using Makerchip. The labs helped me understand how validity conditions, pipeline stages, memory operations, and output selection work together in a digital design.

## 1. Understanding Validity

Validity is an important concept in pipelined hardware design. It indicates whether the data present in a particular pipeline stage is meaningful and should be processed.

In TL-Verilog, validity can be used to control when pipeline logic performs its operations.

### Validity and Reset

One important expression used in this session was:

```verilog
$valid_or_reset = $valid || $reset;
```

Here:

- `$valid` indicates whether the pipeline data is valid.
- `$reset` indicates whether the design is in reset.
- `$valid_or_reset` combines both conditions.

Using validity conditions helps control the execution of pipeline logic without unnecessarily processing invalid data.

## 2. Clock Gating

Clock gating is a technique used in digital circuits to reduce dynamic power consumption by controlling the clock signal supplied to selected portions of a design.

Instead of allowing every circuit block to receive clock pulses continuously, clock gating enables clock activity only when required.

<img width="832" height="400" alt="Screenshot 2026-12-27 080611" src="https://github.com/user-attachments/assets/50d63a1b-e700-400c-8510-9c91d5f51550" />

### Key Points

- Reduces unnecessary switching activity.
- Helps reduce dynamic power consumption.
- Is commonly used in low-power digital designs.
- Requires careful handling of clock-enable conditions.

## 3. Lab 1: 2-Cycle Calculator with Validity

### Objective

The objective of this lab was to implement a two-cycle calculator using TL-Verilog and understand how validity controls the execution of pipeline stages.

### Implementation

I implemented a calculator that performs four basic arithmetic operations:

- Addition
- Subtraction
- Multiplication
- Division

The design uses two pipeline stages:

**Stage @1 – Arithmetic Operations**

The four arithmetic operations are calculated in the first pipeline stage.

**Stage @2 – Output Selection**

The output multiplexer selects the appropriate arithmetic result based on the operation selection signal `$op`.

### Validity Implementation

The following statements were used to generate and control validity:

```verilog
$valid = *cyc_cnt > 2;
$valid_or_reset = $valid || $reset;
```

The validity condition is used to control the calculation pipeline.

### Makerchip Diagram

<img width="1918" height="900" alt="Screenshot 2026-12-27 073737" src="https://github.com/user-attachments/assets/6f4c2882-5e14-4ce9-879b-4aaa4fd47846" />

### Makerchip Waveform

<img width="1918" height="900" alt="Screenshot 2026-12-27 073757" src="https://github.com/user-attachments/assets/425f2159-cde3-4854-8a4f-16037c250298" />

### Observation

- The calculator successfully performs the four arithmetic operations.
- The arithmetic results are calculated in the first pipeline stage.
- The output multiplexer selects the result in the second pipeline stage.
- The waveform helps verify the operation selection and corresponding output values.

### Output and Waveform Analysis

The Makerchip waveform helped me observe the intermediate arithmetic results, operation selection, and final output of the calculator.

For the input values:

- `$val1 = 10`
- `$val2 = 5`

The calculator produced the following results:

| Signal | Operation | Decimal Output | Hexadecimal Output |
|---|---|---:|---|
| `$aa` | Addition (10 + 5) | 15 | `0x0000000F` |
| `$bb` | Subtraction (10 - 5) | 5 | `0x00000005` |
| `$cc` | Multiplication (10 × 5) | 50 | `0x00000032` |
| `$dd` | Division (10 ÷ 5) | 2 | `0x00000002` |

**Understanding the Results**

1. **Addition (`$aa`):** The calculator adds 10 and 5, producing 15.
2. **Subtraction (`$bb`):** It subtracts 5 from 10, producing 5.
3. **Multiplication (`$cc`):** It multiplies 10 by 5, producing 50.
4. **Division (`$dd`):** It divides 10 by 5, producing 2.

The arithmetic results are generated in pipeline stage `@1`. In stage `@2`, the output multiplexer selects the appropriate result according to the operation selection signal `$op`.

The hexadecimal values displayed in the waveform represent the same results in hexadecimal notation. For example, `0x00000032` represents decimal 50.

This confirms the arithmetic functionality and helps demonstrate how data moves through the two-cycle calculator pipeline.

---

## 4. Lab 2: Calculator with Single-Value Memory

### Objective

The objective of this lab was to extend the existing calculator by adding a single-value memory feature that supports storing and recalling a value.

### Implementation

I extended the operation selection signal `$op` from 2 bits to 3 bits to support additional operations.

The calculator supports the following operations:

| Operation | `$op` | Function |
|---|---|---|
| Addition | `000` | Adds two values |
| Subtraction | `001` | Subtracts two values |
| Multiplication | `010` | Multiplies two values |
| Division | `011` | Divides two values |
| Recall | `100` | Retrieves the stored value |
| Memory | `101` | Stores a value in memory |

### Memory and Recall

**MEM Operation**

The MEM operation stores the selected value in a memory location so that it can be used later.

**RECALL Operation**

The RECALL operation retrieves the previously stored value and makes it available at the calculator output.

### Modifications Performed

1. Extended `$op` to 3 bits.
2. Added a memory multiplexer to select the value to be stored.
3. Added the recalled memory value to the output multiplexer.
4. Verified the memory and recall operations using the waveform.

### Makerchip Diagram

<img width="1918" height="900" alt="Screenshot 2026-12-27 074137" src="https://github.com/user-attachments/assets/208ac872-1216-456d-9347-f33c1f6c97b1" />

### Makerchip Waveform

<img width="1918" height="900" alt="Screenshot 2026-12-27 074235" src="https://github.com/user-attachments/assets/e6239d71-2748-48c8-a032-4fe90d23d368" />

### Observation

- The calculator supports the four arithmetic operations.
- The MEM operation stores a value.
- The RECALL operation retrieves the stored value.
- The waveform helps verify the behavior of the memory and output selection logic.

### Output and Waveform Analysis

In the second lab, I extended the calculator with single-value memory functionality.

Along with the four arithmetic operations, the design supports two additional operations:

- **MEM (`101`):** Stores the selected value in memory.
- **RECALL (`100`):** Retrieves the previously stored value.

In my implementation, the value stored in memory is `$val1`, which is 10 (`0x0000000A`).

**Understanding the Memory Output**

1. **Memory Storage:** When the MEM operation is selected, the calculator stores the selected value in `$mem`.
2. **Memory Retention:** The stored value is retained so that it can be accessed during a later operation.
3. **Recall Operation:** When RECALL is selected, the output multiplexer selects the stored memory value.
4. **Final Output:** The recalled value appears at `$out`.

For the input value `$val1 = 10`, the expected recalled value is:

| Signal | Description | Expected Value |
|---|---|---|
| `$mem` | Stored memory value | 10 |
| `$out` during RECALL | Retrieved memory value | 10 |

**Waveform Verification**

The waveform allows me to observe:

- Changes in the operation selection signal `$op`.
- The value being written into memory.
- Retention of the stored value.
- Retrieval of the stored value during the RECALL operation.
- The corresponding final output at `$out`.

The diagram illustrates the memory multiplexer and output selection logic, while the waveform helps verify the behavior of the implemented memory and recall operations.

## 5. Key Learnings

Through this session, I gained practical knowledge of:

- Understanding validity in TL-Verilog.
- Using valid signals to control pipeline execution.
- Understanding the purpose of clock gating in low-power digital design.
- Implementing a two-cycle pipelined calculator.
- Performing arithmetic operations using pipeline stages.
- Extending operation selection using a 3-bit control signal.
- Implementing memory and recall functionality.
- Understanding multiplexer-based data selection.
- Observing and verifying circuit behavior using Makerchip waveforms.

---

## Conclusion

This session helped me understand how validity plays an important role in pipelined digital designs. By implementing the two-cycle calculator and extending it with single-value memory, I gained hands-on experience with pipeline control, arithmetic operations, multiplexers, and memory functionality using TL-Verilog and Makerchip.

These exercises strengthened my understanding of digital logic design and the practical implementation of pipelined hardware.

