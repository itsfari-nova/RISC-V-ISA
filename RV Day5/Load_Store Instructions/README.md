# Load and Store Instructions – Completing the RISC-V CPU

> *"A processor does not only perform arithmetic operations; it must also communicate with memory to load and store data."*

## Table of Contents

1. [Introduction](#1-introduction)
2. [Learning Objectives](#2-learning-objectives)
3. [Understanding Load and Store Instructions](#3-understanding-load-and-store-instructions)
4. [Immediate Generation](#4-immediate-generation)
5. [ALU Address Calculation](#5-alu-address-calculation)
6. [Load Instruction](#6-load-instruction)
7. [Store Instruction](#7-store-instruction)
8. [Memory Access and Writeback](#8-memory-access-and-writeback)
9. [TL-Verilog Implementation](#9-tl-verilog-implementation)
10. [Makerchip Hardware Diagram](#10-makerchip-hardware-diagram)
11. [Waveform Analysis](#11-waveform-analysis)
12. [Key Learnings](#12-key-learnings)
13. [Conclusion](#13-conclusion)

---

## 1. Introduction

In this session, I explored the implementation of **Load and Store instructions** to extend the functionality of the RISC-V CPU using **M5 TL-Verilog in Makerchip**.

Building on the previous CPU implementation, I focused on understanding how the processor accesses data memory, calculates effective addresses, transfers data between registers and memory, and performs register writeback.

The major areas covered in this session were:

- Understanding load and store instructions.
- Generating I-type and S-type immediate values.
- Calculating effective memory addresses using the ALU.
- Reading data from data memory.
- Writing data into data memory.
- Implementing register writeback.
- Understanding memory and register write enable signals.
- Observing pipeline behaviour through Makerchip waveforms.

## 2. Learning Objectives

Through this session, I aimed to:

- Understand the working of RISC-V load instructions.
- Understand the working of RISC-V store instructions.
- Identify instruction fields required for memory operations.
- Generate immediate values for I-type and S-type instructions.
- Calculate effective memory addresses using the ALU.
- Understand data memory read and write operations.
- Implement writeback data selection.
- Understand register-file write enable.
- Understand memory write enable.
- Analyse the CPU datapath using Makerchip.
- Observe signal behaviour through waveform simulation.

## 3. Understanding Load and Store Instructions

Load and Store instructions are used to transfer data between processor registers and data memory.

### 3.1 Load Instructions

A load instruction transfers data from memory into a destination register.

Conceptually:

`rd = Memory[rs1 + immediate]`

Example:

```asm
LW x4, 0(x0)
```

This instruction loads a word from memory address `0` into register `x4`.

<img width="1650" height="700" alt="Screenshot 2026-12-29 194836" src="https://github.com/user-attachments/assets/f1e50cb7-55bc-41ff-9d80-50ca6d620557" />


<img width="1530" height="1000" alt="Screenshot 2026-12-29 194856" src="https://github.com/user-attachments/assets/771949c4-9ab6-4ca2-b157-78a93c795b6c" />

### 3.2 Store Instructions

A store instruction transfers data from a register into data memory.

Conceptually:

`Memory[rs1 + immediate] = rs2`

Example:

```asm
SW x3, 0(x0)
```

This instruction stores the contents of register `x3` into memory address `0`.

### 3.3 Difference Between Load and Store

| Load Instruction | Store Instruction |
|---|---|
| Reads data from memory. | Writes data into memory. |
| Updates a destination register. | Uses a source register for store data. |
| Uses I-type immediate format. | Uses S-type immediate format. |
| Requires register writeback. | Requires memory write enable. |

## 4. Immediate Generation

Load and Store instructions use different immediate formats to calculate effective memory addresses.

### 4.1 I-Type Immediate

Load instructions such as LW use the I-type instruction format.

The immediate is obtained from instruction bits `[31:20]` and sign-extended to 32 bits.

```text
imm_i = sign_extend(instr[31:20])
```

### 4.2 S-Type Immediate

Store instructions such as SW use the S-type instruction format.

The immediate is formed by combining instruction bits `[31:25]` and `[11:7]`.

```text
imm_s = sign_extend({instr[31:25], instr[11:7]})
```

### 4.3 Immediate Selection

- I-type immediate for load instructions.
- S-type immediate for store instructions.

The selected immediate is passed to the Execute stage.

## 5. ALU Address Calculation

The ALU calculates the effective address required by Load and Store instructions.

**Effective Address:**

`Effective Address = Base Register + Immediate Offset`

For example:

```asm
LW x4, 0(x0)
SW x3, 0(x0)
```

The ALU calculates the address using the base register and immediate offset. The calculated address is passed to the Memory Access stage.

## 6. Load Instruction

A Load instruction reads data from data memory and transfers it into a destination register.

### 6.1 Load Instruction Execution Steps

1. Decode the load instruction.
2. Identify the source register and destination register.
3. Generate the I-type immediate.
4. Calculate the effective memory address using the ALU.
5. Read data from the selected memory location.
6. Select the loaded data for writeback.
7. Write the loaded value into the destination register.

### 6.2 Important Load Signals

| Signal | Description |
|---|---|
| `$is_load` | Identifies a load instruction. |
| `$is_load_e` | Load control signal in Execute. |
| `$is_load_w` | Load control signal in Writeback. |
| `$alu_w` | Effective address carried to Memory Access. |
| `$load_data` | Data read from memory. |
| `$write_data` | Selected data for register writeback. |

### 6.3 Load Data Selection

```text
write_data = is_load ? load_data : alu_result
```

The selected data is supplied to the register file for writeback.

## 7. Store Instruction

A Store instruction writes data from a source register into data memory.

### 7.1 Store Instruction Execution Steps

1. Decode the store instruction.
2. Identify the base register and source register.
3. Generate the S-type immediate.
4. Calculate the effective memory address using the ALU.
5. Carry the store data through the pipeline.
6. Generate the memory write enable signal.
7. Write the source register data into the selected memory location.

### 7.2 Important Store Signals

| Signal | Description |
|---|---|
| `$is_store` | Identifies the store instruction. |
| `$is_store_e` | Store control signal in Execute. |
| `$is_store_w` | Store control signal in Writeback. |
| `$store_data` | Data obtained from the source register. |
| `$store_data_w` | Store data carried to Memory Access. |
| `$store_en` | Enables the memory write operation. |
| `$alu_w` | Effective memory address. |

### 7.3 Memory Write Operation

```text
If store_en is active:
    Memory[effective_address] = store_data
```

This ensures that memory is updated only for valid store instructions.

## 8. Memory Access and Writeback

The Memory Access and Writeback stage connects data memory operations with the register file.

### 8.1 Data Memory Read

```text
load_data = dmem[address]
```

For a load instruction, the effective address selects the required memory word.

### 8.2 Writeback Data Selection

- For a load instruction, the data memory output is selected.
- For an arithmetic instruction, the ALU result is selected.

```text
write_data = is_load ? load_data : alu_result
```

### 8.3 Register File Writeback

| Signal | Description |
|---|---|
| `$rf_wr_en` | Enables register-file writing. |
| `$rf_wr_index` | Specifies the destination register. |
| `$rf_wr_data` | Contains the data to be written. |

Register `x0` remains zero and is excluded from normal register writeback.

## 9. TL-Verilog Implementation

The CPU implementation is organized into four pipeline stages.

### 9.1 Stage 1 – Instruction Fetch (`@0`)

- Maintains the program counter.
- Fetches instructions from instruction memory.
- Calculates the next sequential program counter.
- Generates the pipeline-valid signal.

### 9.2 Stage 2 – Instruction Decode (`@1`)

- Extracts opcode and register fields.
- Identifies load and store instructions.
- Generates I-type and S-type immediate values.
- Reads source operands from the register file.

### 9.3 Stage 3 – Execute (`@2`)

- Performs arithmetic operations.
- Calculates effective memory addresses.
- Generates the ALU result.
- Carries store data to the next pipeline stage.

### 9.4 Stage 4 – Memory Access and Writeback (`@3`)

- Reads data from memory for load instructions.
- Generates memory write control for store instructions.
- Selects the correct writeback data.
- Generates register-file write control.
- Updates the destination register when required.

### 9.5 Important Implementation Concepts

- Pipeline-valid propagation.
- Instruction-type identification.
- ALU address calculation.
- Data memory access.
- Store-data propagation.
- Writeback data selection.
- Register write enable.
- Memory write enable.

## 10. Makerchip Hardware Diagram

The Makerchip Diagram view displays the generated hardware structure of the processor.

<img width="1918" height="900" alt="Screenshot 2026-12-31 192532" src="https://github.com/user-attachments/assets/6f0720a0-63aa-4a98-a131-59c82fc7a2f8" />

The diagram helps understand:

- Pipeline stage organization.
- Instruction and control-signal connections.
- ALU input and output paths.
- Immediate generation and selection.
- Data memory access paths.
- Register writeback connections.

The hardware diagram provides a visual representation of how the processor datapath is connected.

## 11. Waveform Analysis

The Makerchip Waveform view is used to observe signal behaviour across simulation cycles.

<img width="1918" height="900" alt="Screenshot 2026-12-31 192614" src="https://github.com/user-attachments/assets/9cd61598-bb6d-4cb9-9669-b0f783eb9984" />

<img width="1918" height="900" alt="Screenshot 2026-12-31 192648" src="https://github.com/user-attachments/assets/8c77a08c-2057-460e-a8ff-11947c60dbc9" />

Important signals examined include:

- `$alu_result`
- `$alu_w`
- `$rf_wr_data`
- `$rf_wr_en`
- `$rf_wr_index`
- `$store_data_w`
- `$store_en`
- `$is_load`
- `$is_load_e`
- `$is_load_w`
- `$is_store`
- `$is_store_e`
- `$is_store_w`
- `$load_data`
- `$write_data`

### 11.1 Load Signal Propagation

- `$is_load` identifies the instruction during Decode.
- `$is_load_e` carries the load indication into Execute.
- `$is_load_w` carries the load indication into Memory Access and Writeback.

### 11.2 Store Signal Propagation

- `$is_store` identifies the store instruction.
- `$is_store_e` carries the store indication into Execute.
- `$is_store_w` carries the store indication into Memory Access and Writeback.

The store enable signal controls the memory write operation.

### 11.3 Observing Writeback Signals

The following signals help understand register writeback:

- `$rf_wr_en`
- `$rf_wr_index`
- `$rf_wr_data`

These signals indicate whether a register update is enabled, which destination register is selected, and what data is supplied for writing.

## 12. Key Learnings

- Load instructions transfer data from memory into registers.
- Store instructions transfer data from registers into memory.
- I-type and S-type instructions use different immediate formats.
- The ALU calculates effective memory addresses.
- Data memory read and write operations require appropriate control signals.
- Writeback logic selects between ALU results and memory data.
- Pipeline control signals must remain aligned with their corresponding instructions.
- Makerchip diagrams help visualize processor hardware connections.
- Waveform analysis helps understand signal propagation across pipeline stages.

## 13. Conclusion

In this session, I explored the implementation of Load and Store instructions and extended the RISC-V CPU datapath with memory access and writeback functionality.

I understood how the ALU calculates effective memory addresses, how load instructions retrieve data from memory, and how store instructions transfer register data into memory.

I also studied the propagation of load and store control signals through the pipeline and the role of register-file writeback.

Using Makerchip's hardware diagram and waveform views helped me understand the processor datapath and observe its behaviour across simulation cycles.

This session provided a deeper understanding of how a RISC-V processor interacts with data memory and how memory operations are integrated into the CPU pipeline.
