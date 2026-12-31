# RV Day 5 – Pipelining and Load/Store Instructions

> *"Pipelining improves processor performance by allowing multiple instructions to progress through different execution stages simultaneously."*

## Table of Contents

1. [Introduction](#1-introduction)
2. [Topics Covered](#2-topics-covered)
3. [Load and Store Instructions](#3-load-and-store-instructions)
4. [Pipelining the CPU](#4-pipelining-the-cpu)
5. [Solutions to Pipeline Hazards](#5-solutions-to-pipeline-hazards)
6. [CPU Pipeline Implementation](#6-cpu-pipeline-implementation)
7. [Makerchip Simulation and Analysis](#7-makerchip-simulation-and-analysis)
8. [Key Learnings](#8-key-learnings)
9. [Conclusion](#9-conclusion)

---

## 1. Introduction

Day 5 focused on extending the RISC-V CPU implementation by exploring Load and Store instructions, CPU pipelining and pipeline hazards.

The session covered how a processor communicates with data memory, how instructions progress through different pipeline stages, and how dependencies between instructions can affect processor execution.

Using M5 TL-Verilog in Makerchip, I explored the processor datapath, pipeline structure, memory access operations and control signal propagation.

The major areas covered during this session were:

- Load and Store instruction implementation.
- Understanding data memory operations.
- Effective address calculation using the ALU.
- Understanding CPU pipelining.
- Exploring pipeline stages.
- Understanding pipeline validity.
- Studying pipeline hazards and their solutions.
- Analysing hardware diagrams and simulation waveforms.

## 2. Topics Covered

The major topics covered during Day 5 were:

1. Load and Store Instructions.
2. Pipelining the CPU.
3. Solutions to Pipeline Hazards.

## 3. Load and Store Instructions

This section focused on understanding how the RISC-V processor transfers data between registers and memory.

### 3.1 Load Instructions

Load instructions are used to read data from memory and transfer it into a destination register.

Studied the working of the LW instruction and how data is retrieved from the required memory address.

Example:

```asm
LW x4, 0(x0)
```

Important concepts:

- Understanding the load instruction format.
- Identifying the source and destination registers.
- Generating the I-type immediate.
- Calculating the effective memory address.
- Reading data from memory.
- Writing loaded data into the destination register.

### 3.2 Store Instructions

Store instructions are used to transfer data from a register into data memory.

Studied the working of the SW instruction and how data is stored at the calculated memory address.

Example:

```asm
SW x3, 0(x0)
```

Important concepts:

- Understanding the store instruction format.
- Identifying the base register and source register.
- Generating the S-type immediate.
- Calculating the effective memory address.
- Carrying store data through the pipeline.
- Generating memory write enable.
- Writing data into memory.

### 3.3 Immediate Generation

Load and Store instructions use different immediate formats.

**I-Type Immediate:**

Used by Load instructions.

```text
imm_i = sign_extend(instr[31:20])
```

**S-Type Immediate:**

Used by Store instructions.

```text
imm_s = sign_extend({instr[31:25], instr[11:7]})
```

### 3.4 ALU Address Calculation

The ALU calculates the effective memory address using the base register and immediate offset.

```text
Effective Address = Base Register + Immediate Offset
```

This calculated address is used to access the required memory location.

### 3.5 Memory Access and Writeback

Studied how memory data is transferred between data memory and the register file.

Important concepts:

- Data memory read operation.
- Data memory write operation.
- Store data propagation.
- Load data selection.
- Register write enable.
- Destination register selection.
- Writeback data selection.

For Load instructions, memory data is selected for register writeback.

For arithmetic instructions, the ALU result is selected for register writeback.

## 4. Pipelining the CPU

This section focused on understanding how pipelining improves processor execution by dividing instruction processing into multiple stages.

### 4.1 Introduction to Pipelining

In a non-pipelined processor, an instruction completes its processing before the next instruction progresses through the same execution process.

Pipelining allows different instructions to occupy different stages simultaneously.

This improves instruction throughput by overlapping instruction execution.

### 4.2 Pipeline Stages

Explored the four-stage CPU pipeline:

| Stage | Pipeline Stage | Description |
|---|---|---|
| `@0` | Instruction Fetch | Fetches instructions from instruction memory. |
| `@1` | Instruction Decode | Decodes instructions and identifies operands. |
| `@2` | Execute | Performs ALU operations and address calculations. |
| `@3` | Memory Access and Writeback | Performs memory operations and register writeback. |

### 4.3 Instruction Fetch Stage

The Fetch stage is responsible for:

- Maintaining the Program Counter.
- Fetching instructions from instruction memory.
- Generating the next instruction address.
- Passing fetched instructions to the next pipeline stage.

### 4.4 Instruction Decode Stage

The Decode stage performs:

- Instruction decoding.
- Opcode identification.
- Register field extraction.
- Immediate generation.
- Operand preparation.
- Control signal generation.

### 4.5 Execute Stage

The Execute stage performs:

- Arithmetic operations.
- Logical operations.
- ALU operation selection.
- Effective memory address calculation.
- Execution of supported instruction operations.

### 4.6 Memory Access and Writeback Stage

The final stage performs:

- Memory read operations for Load instructions.
- Memory write operations for Store instructions.
- Writeback data selection.
- Register-file write enable generation.
- Destination register updates.

### 4.7 Pipeline Validity

Studied the importance of pipeline validity in identifying whether a pipeline stage contains a valid instruction.

Pipeline validity helps control instruction flow and prevents invalid pipeline entries from performing unintended operations.

## 5. Solutions to Pipeline Hazards

This section focused on understanding pipeline hazards and the problems that can occur when multiple instructions execute simultaneously.

### 5.1 Understanding Pipeline Hazards

A pipeline hazard occurs when an instruction cannot proceed normally because of a dependency or conflict during pipeline execution.

Studied the different types of pipeline hazards.

### 5.2 Structural Hazards

Structural hazards occur when multiple instructions require the same hardware resource at the same time.

Understanding resource conflicts and the importance of proper hardware organization helps prevent these hazards.

### 5.3 Data Hazards

Data hazards occur when an instruction depends on the result of an earlier instruction that has not yet completed.

Example:

```asm
ADD x3, x1, x2
SUB x4, x3, x1
```

The second instruction depends on the value produced by the first instruction.

Studied how instruction dependencies affect pipeline execution.

### 5.4 Control Hazards

Control hazards occur when the processor encounters branch or jump instructions and the next instruction address depends on the control-flow decision.

Studied how changes in instruction flow can affect instructions already present in the pipeline.

### 5.5 Techniques for Handling Pipeline Hazards

Explored the concepts used to handle pipeline hazards:

- **Forwarding:** Transfers results directly between pipeline stages to reduce data dependency delays.
- **Stalling:** Temporarily pauses pipeline execution when an instruction cannot proceed.
- **Flushing:** Removes incorrect or invalid instructions from the pipeline after a control-flow change.
- **Hazard Detection:** Identifies dependencies and conflicts that may affect instruction execution.

## 6. CPU Pipeline Implementation

The practical implementation involved understanding how different processor components and signals work together across pipeline stages.

Important implementation concepts included:

- Pipeline stage organization.
- Instruction and control signal propagation.
- Pipeline-valid handling.
- ALU result propagation.
- Register-file read and write operations.
- Load and Store control signals.
- Memory access and writeback.
- Pipeline dependency handling.

The CPU implementation helped connect the concepts of instruction execution, memory operations and pipelining.

## 7. Makerchip Simulation and Analysis

Makerchip was used to understand and analyse the generated hardware implementation.

### 7.1 Hardware Diagram

The Makerchip Diagram view helped visualize:

- CPU pipeline structure.
- Connections between different pipeline stages.
- ALU datapath connections.
- Register-file connections.
- Memory access paths.
- Control signal propagation.

### 7.2 Waveform Analysis

The Waveform view helped observe how signals change across simulation cycles.

Important signals included:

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

Waveform analysis helped understand how instructions and their corresponding control signals move through the pipeline.

## 8. Key Learnings

- Understood the working of Load and Store instructions.
- Learned the difference between I-type and S-type immediate formats.
- Understood effective memory address calculation.
- Explored data memory read and write operations.
- Learned how register writeback works.
- Understood the importance of pipeline stages.
- Explored instruction execution through a four-stage pipeline.
- Understood pipeline validity and instruction flow.
- Studied structural, data and control hazards.
- Learned the concepts of forwarding, stalling and flushing.
- Used Makerchip diagrams to understand hardware organization.
- Used waveform analysis to observe pipeline signal behaviour.
- Gained practical experience in RISC-V CPU development using M5 TL-Verilog.

## 9. Conclusion

Day 5 provided a deeper understanding of RISC-V CPU implementation by combining memory operations, pipelining and pipeline hazard concepts.

Through Load and Store instruction implementation, I explored how the processor communicates with data memory and how the ALU calculates effective memory addresses.

Through CPU pipelining, I understood how instructions progress through Fetch, Decode, Execute and Memory Access/Writeback stages.

I also studied pipeline hazards and the concepts used to handle instruction dependencies and control-flow changes.

The practical work in Makerchip helped me understand the processor hardware structure, observe signal propagation and connect theoretical concepts with CPU implementation.

Overall, Day 5 strengthened my understanding of processor datapath design, memory operations and pipelined CPU architecture.
