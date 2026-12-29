# Register File and Execution Logic

> *“A processor does not just fetch and decode instructions; it must also access operands, perform operations, and store the results.”*

## Table of Contents

1. [Introduction](#introduction)
2. [Learning Objectives](#learning-objectives)
3. [Overview of the Implementation](#overview-of-the-implementation)
4. [Register File Implementation](#register-file-implementation)
   - [Register File Read Operation](#1-register-file-read-operation)
   - [Register File Write Operation](#2-register-file-write-operation)
   - [Register File Instantiation](#3-register-file-instantiation)
5. [Execution Logic](#execution-logic)
   - [ALU Operand Selection](#alu-operand-selection)
   - [Arithmetic Operations](#arithmetic-operations)
6. [Makerchip Design Diagram](#makerchip-design-diagram)
7. [Simulation and Waveform Analysis](#simulation-and-waveform-analysis)
8. [Key Learnings](#key-learnings)
9. [Conclusion](#conclusion)

---

## 1. Introduction

In this lab, I continued developing the RISC-V processor by implementing the Register File and basic execution logic using TL-Verilog in Makerchip.

The Fetch and Decode stages were already implemented in the previous lab. Building upon that work, I extended the existing design by introducing register file access, ALU operand selection, arithmetic operations, and register write-back logic.

The Register File is an important component of a processor because it stores the data required by instructions and provides operands for execution.

I integrated the new logic into the existing `top.tlv` file while maintaining the previously implemented pipeline structure.

## 2. Learning Objectives

Through this implementation, I aimed to understand:

- The purpose and organization of a RISC-V Register File.
- How source register addresses are used to read operands.
- How two register read ports operate.
- How destination register selection works during write-back.
- The importance of register write-enable signals.
- How ALU operands are selected.
- How basic arithmetic operations are performed.
- How to instantiate a Register File using an M5 macro.
- How to observe register file activity through Makerchip diagrams and waveforms.

## 3. Overview of the Implementation

The implementation extends the existing processor pipeline with the following components:

1. Register File Read
2. ALU Operand Selection
3. Arithmetic Execution
4. Register File Write
5. Register File Instantiation

The decoded instruction information is used to identify the source and destination registers and determine the required operation.

## 4. Register File Implementation

The Register File provides storage for the processor's general-purpose registers.

In a RISC-V processor, the integer Register File contains 32 registers, from `x0` to `x31`.

- `x0` always contains zero.
- `x1` to `x31` are general-purpose registers.
- Source register fields identify the operands to be read.
- The destination register field identifies where the result is written.

### 1. Register File Read Operation

The read operation retrieves operand values from the registers specified by the instruction.

<img width="1432" height="500" alt="Screenshot 2026-12-29 203906" src="https://github.com/user-attachments/assets/bb11bddf-9901-4294-bcbe-d97a6366b5cb" />

Two read ports are used:

**Read Port 1**

- Uses the `rs1` field.
- Identifies the first source register.
- Provides the first operand to the execution logic.

**Read Port 2**

- Uses the `rs2` field.
- Identifies the second source register.
- Provides the second operand to the execution logic.

The corresponding read signals include:

| Signal | Purpose |
|---|---|
| `$rf_rd_en1` | Enables the first read port |
| `$rf_rd_en2` | Enables the second read port |
| `$rf_rd_index1` | Selects the first source register |
| `$rf_rd_index2` | Selects the second source register |
| `$rf_rd_data1` | First register read data |
| `$rf_rd_data2` | Second register read data |

The read data is passed to the execution section as the source operands.

### 2. Register File Write Operation

After execution, the result is prepared for writing into the destination register.

The write operation uses the destination register address and write-enable signal.

| Signal | Purpose |
|---|---|
| `$rf_wr_en` | Enables register write operation |
| `$rf_wr_index` | Selects the destination register |
| `$rf_wr_data` | Contains the data to be written |

The write-enable signal determines whether a register update should take place.

The implementation also prevents writing to `x0`, maintaining the RISC-V requirement that this register always contains zero.

### 3. Register File Instantiation

After defining the required read and write signals, I instantiated the Register File using the M5 macro.

```verilog
m5+rf(@7, @7)
```

This macro integrates the Register File into the pipeline at stage `@7`.

The Register File instantiation connects the read and write operations to the corresponding pipeline signals.

## 5. Execution Logic

After retrieving the source operands from the Register File, the execution logic performs the required arithmetic operations.

### ALU Operand Selection

The Arithmetic Logic Unit (ALU) receives two operands.

- The first operand comes from the first register read port.
- The second operand is selected between the second register value and the generated immediate value.

The `$alu_src` control signal determines the second operand selection.

This allows the execution logic to support both register-based and immediate-based arithmetic operations.

### Arithmetic Operations

The basic ALU implementation includes the following operations:

| ALU Operation | Function | Description |
|---|---|---|
| `0000` | ADD | Performs addition |
| `0001` | SUB | Performs subtraction |
| `1111` | Default | Unsupported operation |

The arithmetic result is made available to the Register File write-back logic.

The destination register and write-enable signals determine whether the result is written back.

## 6. Makerchip Design Diagram

I used Makerchip to visualize the integrated Register File implementation and understand the connections between the different components.

The design diagram represents the organization of the pipeline and the interaction between the Register File and execution logic.

### Understanding the Design Diagram

The important parts of the diagram include:

- **Register File Read:** Provides the two source operands using the register addresses.
- **ALU Operand Selection:** Selects the appropriate second operand.
- **ALU:** Performs the selected arithmetic operation.
- **Register File Write:** Provides the destination register address, write data, and write-enable control.
- **Pipeline Stage `@7`:** Represents the stage where the Register File logic is integrated.

The diagram helps visualize how the decoded instruction information is used by the Register File and execution section.

**Makerchip Design Diagram:**

<img width="1910" height="900" alt="Screenshot 2026-12-29 202900" src="https://github.com/user-attachments/assets/bc6de4fc-fe98-4ebe-9995-f3aa9cf7e6e7" />

## 7. Simulation and Waveform Analysis

After implementing the Register File and execution logic, I examined the simulation waveform in Makerchip to understand how the signals changed during execution.

The waveform provides a time-based view of the internal signals and helps observe register read and write activity.

### Important Waveform Signals

| Signal | What it represents |
|---|---|
| `$rf_rd_en1` | First read-port enable |
| `$rf_rd_en2` | Second read-port enable |
| `$rf_rd_index1` | First source register address |
| `$rf_rd_index2` | Second source register address |
| `$rf_rd_data1` | First source register value |
| `$rf_rd_data2` | Second source register value |
| `$rf_wr_en` | Register write enable |
| `$rf_wr_index` | Destination register address |
| `$rf_wr_data` | Data provided for register write-back |

### Observations from the Waveform

While examining the waveform, I observed changes in the register file write-related signals.

**1. Register Write Data**

The `$rf_wr_data` signal showed different values during the simulation.

The observed values included:

| Waveform Value | Decimal Equivalent |
|---|---:|
| `0` | 0 |
| `5` | 5 |
| `b` | 11 |

The waveform displays these values in hexadecimal representation.

For example:

- `0` represents zero.
- `5` represents decimal five.
- `b` represents decimal eleven.

These changes show that different data values were being presented to the register write path during simulation.

**2. Destination Register Index**

The `$rf_wr_index` signal also changed during the simulation.

The observed values included:

| Waveform Value | Selected Register |
|---|---|
| `0` | `x0` |
| `1` | `x1` |
| `2` | `x2` |

This signal identifies the destination register associated with the write operation.

**3. Register Write Enable**

The `$rf_wr_en` signal is important because it indicates when the register file write operation is enabled.

By observing this signal alongside `$rf_wr_index` and `$rf_wr_data`, I could understand how the write-control logic coordinates the destination register and the data being provided.

**4. Read Signals**

The read-port signals represent the source register addresses and their corresponding data values.

Observing these signals helps understand how the Register File supplies operands to the execution logic.

<img width="1416" height="500" alt="Screenshot 2026-12-29 204110" src="https://github.com/user-attachments/assets/bd0faeb2-f2f2-4ae2-a052-0ec813aa3ef8" />

### Overall Waveform Understanding

The waveform helped me understand the relationship between register addresses, read data, write data, and write-enable control.

In particular, observing the changes in `$rf_wr_data` and `$rf_wr_index` helped me understand how the write-back interface behaves during simulation.

**Makerchip Simulation Waveform:**

<img width="1918" height="900" alt="Screenshot 2026-12-29 203012" src="https://github.com/user-attachments/assets/b821a0e1-3e11-4b39-92c1-c4acdd744b01" />

## 8. Key Learnings

Through this lab, I gained practical understanding of:

- Integrating a Register File into an existing RISC-V processor pipeline.
- Understanding the two-read-port structure of a Register File.
- Selecting source and destination registers.
- Generating register read and write control signals.
- Understanding the purpose of register write-back.
- Selecting ALU operands using control signals.
- Performing basic addition and subtraction operations.
- Understanding the relationship between the Register File and ALU.
- Analyzing internal processor signals using Makerchip waveforms.
- Interpreting hexadecimal values displayed in simulation waveforms.

## 9. Conclusion

This lab helped me understand the role of the Register File and its interaction with the execution unit in a RISC-V processor.

By extending my previous Fetch and Decode implementation, I explored how source operands are accessed, how arithmetic operations are performed, and how results are prepared for register write-back.

The Makerchip design diagram provided a visual understanding of the component connections, while the simulation waveform helped me observe changes in register-related signals.

This implementation strengthened my understanding of processor datapath organization and provided a foundation for further development of the RISC-V CPU.
