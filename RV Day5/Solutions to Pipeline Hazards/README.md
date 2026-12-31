# Solutions for Pipeline Hazards

> *"A reliable processor must handle instruction dependencies and control-flow changes while maintaining correct execution."*

## Table of Contents

1. [Introduction](#introduction)
2. [Learning Objectives](#learning-objectives)
3. [Understanding Pipeline Hazards](#understanding-pipeline-hazards)
4. [Register File Bypass](#register-file-bypass)
5. [Branch Handling](#branch-handling)
6. [Instruction Decode](#instruction-decode)
7. [TL-Verilog Implementation](#tl-verilog-implementation)
8. [Makerchip Hardware Diagram](#makerchip-hardware-diagram)
9. [Waveform Analysis](#waveform-analysis)
10. [Key Learnings](#key-learnings)

---

## 1. Introduction

On Day 5 of the RISC-V course, I explored the solutions for pipeline hazards using **TL-Verilog in Makerchip**.

Building on the CPU implementation from the previous session, I focused on handling data dependencies, implementing register-file bypassing, managing branch instructions, and maintaining correct instruction flow.

The major areas covered in this session were:

- Register-file bypassing and forwarding.
- Data dependency handling.
- Branch-condition evaluation.
- Branch target calculation.
- Program counter redirection.
- Pipeline validity management.
- Instruction decoding and control-signal generation.

## 2. Learning Objectives

Through this session, I aimed to:

- Understand the causes of pipeline hazards.
- Identify dependencies between instructions.
- Understand register-file bypassing.
- Implement operand selection using forwarding logic.
- Understand branch-condition evaluation.
- Manage branch-related pipeline validity.
- Understand program counter redirection.
- Decode different RISC-V instruction types.
- Analyze the hardware implementation using Makerchip.
- Observe signal behaviour through waveform simulation.

## 3. Understanding Pipeline Hazards

A pipeline hazard occurs when an instruction cannot proceed normally because of a dependency or a change in the instruction execution flow.

The session mainly focused on data dependencies and branch-related control hazards.

### 3.1 Data Hazards

A data hazard occurs when an instruction requires a value that is being produced or updated by an earlier instruction.

For example, when an instruction writes a destination register and a following instruction requires that same register as a source operand, a dependency exists.

If the updated value has not yet reached the register file, the processor needs a mechanism to obtain the correct value.

### 3.2 Control Hazards

A control hazard occurs when the normal sequence of instruction execution changes due to a branch instruction.

When a branch is taken, the processor must redirect the program counter to the branch target and manage instructions fetched along the previous execution path.

## 4. Register File Bypass

Register-file bypassing, also known as forwarding, is a technique used to handle data dependencies between instructions.

A dependent instruction may require a register value before the previous instruction has written its result back into the register file.

Instead of using an outdated register value, bypassing allows the processor to select an available result directly from an earlier pipeline stage.

### 4.1 Working Principle

The bypass logic checks:

1. Whether register writing is enabled.
2. Whether the previous destination register matches the current source register.
3. Whether the required result is available for forwarding.

The operand selection works conceptually as follows:

```text
If destination register matches source register
AND register write is enabled:
    Select the forwarded result.
Otherwise:
    Select the register-file read value.
```

Separate bypass selection is performed for both source operands.

### 4.2 Important Signals

| Signal | Description |
|---|---|
| `$rf_wr_en` | Register-file write enable. |
| `$rf_wr_index` | Destination register index. |
| `$rf_wr_data` | Data supplied for register writeback. |
| `$rf_rd_data1` | First register-file read value. |
| `$rf_rd_data2` | Second register-file read value. |
| `$src1_value` | Selected first source operand. |
| `$src2_value` | Selected second source operand. |

### 4.3 Purpose of Bypassing

Register-file bypassing helps provide the latest available operand value to a dependent instruction without unnecessarily waiting for the register-file writeback operation.

It improves the handling of data dependencies and supports correct instruction execution.

## 5. Branch Handling

Branch instructions change the normal sequential flow of instruction execution.

For a normal instruction, the program counter advances to the next instruction. When a branch is taken, the PC must be redirected to the calculated branch target.

### 5.1 Branch Handling Steps

1. Identify the branch instruction during Decode.
2. Obtain the required source operands.
3. Evaluate the branch condition during Execute.
4. Generate the branch-taken signal.
5. Calculate the branch target address.
6. Redirect the program counter when the branch is taken.
7. Manage pipeline validity to prevent incorrect instructions from progressing.

### 5.2 Branch Conditions

| Instruction | Description |
|---|---|
| `BEQ` | Branch if equal. |
| `BNE` | Branch if not equal. |
| `BLT` | Branch if less than (signed). |
| `BGE` | Branch if greater than or equal (signed). |
| `BLTU` | Branch if less than (unsigned). |
| `BGEU` | Branch if greater than or equal (unsigned). |

### 5.3 Important Signals

| Signal | Description |
|---|---|
| `$taken_br` | Indicates the branch decision. |
| `$valid_taken_br` | Indicates a valid taken branch. |
| `$br_tgt_pc` | Calculated branch target address. |
| `$pc` | Program counter. |
| `$valid` | Pipeline instruction validity. |

### 5.4 Pipeline Validity Management

When a branch is taken, instructions fetched along the previous sequential path may no longer be relevant.

Pipeline validity signals help identify which instructions should continue through the pipeline.

This prevents instructions belonging to an incorrect execution path from being treated as valid operations.

### 5.5 Purpose of Branch Handling

Branch handling ensures that the processor follows the correct instruction sequence after evaluating a branch condition.

## 6. Instruction Decode

Instruction decoding identifies the operation specified by an instruction and generates the corresponding control signals.

The Decode stage examines the instruction fields to determine the instruction type and its required operation.

### 6.1 Important Instruction Fields

| Field | Description |
|---|---|
| `opcode` | Identifies the instruction category. |
| `rd` | Destination register. |
| `rs1` | First source register. |
| `rs2` | Second source register. |
| `funct3` | Additional operation identification field. |
| `funct7` | Further distinguishes certain operations. |

### 6.2 Instruction Categories

The implementation includes decoding for:

- Register-register arithmetic instructions.
- Immediate arithmetic instructions.
- Branch instructions.
- Upper-immediate instructions.
- Jump-related instructions.

The decoded instruction information generates the control signals required by the subsequent pipeline stages.

It helps determine which operands are required, which operation must be performed, and whether the result should be written back.

## 7. TL-Verilog Implementation

I implemented the pipeline hazard-handling logic using **TL-Verilog in Makerchip**.

The implementation builds on the Fetch and Decode functionality developed in the previous session.

The major implementation areas include:

1. Register-file read operations.
2. Register-file bypass logic.
3. Source operand selection.
4. Arithmetic and logical operations.
5. Branch-condition evaluation.
6. Branch target calculation.
7. Program counter redirection.
8. Pipeline validity management.
9. Register-file writeback.

### 7.1 Pipeline Stage References

The `@` notation identifies the pipeline stage in which a signal is defined.

| Notation | Pipeline Stage |
|---|---|
| `@0` | Fetch |
| `@1` | Decode |
| `@2` | Register Read |
| `@3` | Execute |
| `@4` | Writeback |

The `>>` operator is used to reference signals from earlier pipeline stages.

This allows information to be transferred between stages while maintaining the relationship between signals belonging to the same instruction.

### 7.2 RTL Implementation Screenshots

The following screenshots document the important sections of my TL-Verilog implementation.

**Register File Bypass**

<img width="1800" height="900" alt="Screenshot 2026-12-29 193441" src="https://github.com/user-attachments/assets/56de49c9-c9ca-4b80-ab68-cc1f91eb908a" />

**Branch Handling**

<img width="1590" height="900" alt="Screenshot 2026-12-29 194247" src="https://github.com/user-attachments/assets/682aa983-14e6-47ef-ae83-cddcd1426397" />

<img width="1677" height="700" alt="Screenshot 2026-12-29 194318" src="https://github.com/user-attachments/assets/f18a2a0c-c2cd-4ce1-92d4-5f156c4b8c84" />

## 8. Makerchip Hardware Diagram

The Makerchip Diagram view provides a visual representation of the hardware generated from the TL-Verilog implementation.

It helps me understand the hardware connections and relationships between the different logic blocks.

The diagram represents the hardware involved in:

- Register-file access.
- Source operand selection.
- Bypass logic.
- Arithmetic and logical operations.
- Branch-condition evaluation.
- Branch target calculation.
- Program counter redirection.
- Result generation and register writeback.

The connections between the blocks illustrate how information flows through the implemented processor.

### Hardware Diagram Screenshot

<img width="1910" height="900" alt="Screenshot 2026-12-31 185849" src="https://github.com/user-attachments/assets/4e10bd48-2ee9-42b8-84d9-10b42ee70213" />

## 9. Waveform Analysis

The Makerchip Waveform view allows me to observe signal values and their changes across simulation cycles.

I used the waveform to examine register validity, operand values, branch decisions, and pipeline validity behaviour.

### 9.1 Important Waveform Signals

| Signal | Description |
|---|---|
| `clk` | Clock signal controlling sequential operation. |
| `reset` | Processor reset signal. |
| `@0$valid` | Instruction validity in Fetch. |
| `@1$rs1_valid` | First source-register validity in Decode. |
| `@2$rs1_valid_r` | Registered first source-register validity. |
| `@1$rs2_valid` | Second source-register validity in Decode. |
| `@2$rs2_valid_r` | Registered second source-register validity. |
| `@2$src1_value` | First source operand value. |
| `@2$src2_value` | Second source operand value. |
| `@3$src1_e` | First operand in Execute. |
| `@3$src2_e` | Second operand in Execute. |
| `@3$taken_br` | Branch decision signal. |
| `@3$valid_e` | Instruction validity in Execute. |
| `@3$valid_taken_br` | Valid branch-taken indication. |

### 9.2 Waveform Observations

**1. Clock and Reset**

The clock signal provides the timing reference for the processor, while reset initializes the design.

**2. Register Validity Signals**

The source-register validity signals indicate whether the decoded instruction requires the corresponding source registers.

Their registered versions show how this information is carried into the next pipeline stage.

**3. Operand Values**

The `src1_value` and `src2_value` signals represent the selected source operands.

Observing these signals helps understand how the processor obtains the values required for execution.

**4. Branch Decision**

The `taken_br` signal represents the branch decision generated during execution.

The `valid_taken_br` signal combines branch information with instruction validity.

**5. Pipeline Validity**

The validity signals indicate whether an instruction is active at different stages.

Their changes help illustrate instruction flow and branch-related pipeline handling.

### 9.3 Simulation Waveform Screenshot

<img width="1910" height="900" alt="Screenshot 2026-12-31 190229" src="https://github.com/user-attachments/assets/c6549d55-2e14-4ee6-8b0e-0c27e3077c5a" />

### 9.4 Overall Simulation Observations

From the waveform, I observed:

- Clock activity across simulation cycles.
- Changes in source-register validity signals.
- Operand values being transferred between stages.
- Execute-stage operand signals.
- Branch decision activity.
- Changes in pipeline validity signals.

The waveform helped me connect the RTL implementation with its cycle-by-cycle simulation behaviour.

## 10. Key Learnings

Through this session, I developed a better understanding of pipeline hazard handling and its importance in processor design.

My key takeaways were:

- Data dependencies can affect the normal flow of instructions.
- Register-file bypassing helps provide the latest available operand values.
- Separate bypass selection is required for both source operands.
- Branch instructions require condition evaluation and program counter redirection.
- Pipeline validity management helps maintain correct instruction flow.
- Instruction decoding generates the control information required for processor operations.
- TL-Verilog allows pipeline-stage relationships to be expressed clearly.
- Makerchip Diagram and Waveform views help visualize hardware connections and simulation behaviour.

