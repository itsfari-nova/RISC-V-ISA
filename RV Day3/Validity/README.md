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

![2-Cycle Calculator with Validity - Diagram](validity_calculator_diagram.png)

### Makerchip Waveform

![2-Cycle Calculator with Validity - Waveform](validity_calculator_waveform.png)

### Observation

- The calculator successfully performs the four arithmetic operations.
- The arithmetic results are calculated in the first pipeline stage.
- The output multiplexer selects the result in the second pipeline stage.
- The waveform helps verify the operation selection and corresponding output values.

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

![Calculator with Single-Value Memory - Diagram](single_value_memory_diagram.png)

### Makerchip Waveform

![Calculator with Single-Value Memory - Waveform](single_value_memory_waveform.png)

### Observation

- The calculator supports the four arithmetic operations.
- The MEM operation stores a value.
- The RECALL operation retrieves the stored value.
- The waveform helps verify the behavior of the memory and output selection logic.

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

