# Pipelined RISC-V CPU Micro-architecture

> Pipelining improves processor performance by allowing multiple instructions to be processed simultaneously across different stages.

This lab focuses on developing a three-stage pipelined RISC-V CPU using Makerchip M5 and TL-Verilog. It covers the Fetch, Decode and Execute stages, pipeline validity, data hazards, control hazards, forwarding, branch handling and pipeline flush.

## Table of Contents

- [Learning Objectives](#learning-objectives)
- [Introduction to Pipelining](#introduction-to-pipelining)
- [Pipeline Architecture](#pipeline-architecture)
- [Three-Stage Pipeline](#three-stage-pipeline)
- [Waterfall Diagram](#waterfall-diagram)
- [Pipeline Validity](#pipeline-validity)
- [Register File and Execution](#register-file-and-execution)
- [Hazard Detection](#hazard-detection)
- [Forwarding Logic](#forwarding-logic)
- [Branch Handling and Pipeline Flush](#branch-handling-and-pipeline-flush)
- [Makerchip Lab Implementation](#makerchip-lab-implementation)
- [Makerchip Design Diagram](#makerchip-design-diagram)
- [Simulation and Waveform Analysis](#simulation-and-waveform-analysis)
- [Key Learnings](#key-learnings)
- [Conclusion](#conclusion)

## Learning Objectives

- Understand the concept of CPU pipelining.
- Understand the three-stage pipeline architecture.
- Implement Fetch, Decode and Execute stages.
- Understand pipeline timing using waterfall diagrams.
- Implement pipeline validity using `$valid`.
- Understand register-file access and execution.
- Identify data hazards and control hazards.
- Understand forwarding and operand selection.
- Learn branch handling and pipeline flushing.
- Analyze the Makerchip design diagram and simulation waveform.

## Introduction to Pipelining

Pipelining is a technique used in processor design to improve instruction throughput by dividing instruction execution into multiple stages.

Instead of completing one instruction before starting the next, different instructions can occupy different pipeline stages simultaneously.

For example:

- One instruction can be in the Fetch stage.
- Another instruction can be in the Decode stage.
- Another instruction can be in the Execute stage.

This allows the processor to work on multiple instructions during the same clock cycle.

## Pipeline Architecture

The Day 5 implementation uses three main pipeline stages:

1. Fetch
2. Decode
3. Execute

Each stage performs a specific task and passes the required information to the next stage.

```mermaid
flowchart LR
    F["Fetch (@0)"] --> D["Decode (@1)"]
    D --> E["Execute (@2)"]
    E -.->|"Branch redirect"| F
```

## Three-Stage Pipeline

### 1. Fetch Stage – `@0`

The Fetch stage retrieves instructions from instruction memory using the Program Counter.

Main operations:

- Maintain and update the Program Counter.
- Fetch instructions from instruction memory.
- Generate the instruction validity signal.
- Pass the instruction and PC to the Decode stage.
- Handle the starting condition of the pipeline.

Important signals:

- `$pc`
- `$instr`
- `$reset`
- `$start`
- `$valid`

### 2. Decode Stage – `@1`

The Decode stage interprets the fetched instruction and identifies the required operands and operation.

Main operations:

- Decode instruction fields.
- Identify source and destination registers.
- Generate immediate values.
- Read operands from the register file.
- Identify the operation to be performed.
- Pass decoded information to the Execute stage.

Important signals include:

- `$instr_d`
- `$valid_d`
- `$rs1`
- `$rs2`
- `$rd`
- `$imm`

### 3. Execute Stage – `@2`

The Execute stage performs the operation specified by the decoded instruction.

Main operations:

- Select the required operands.
- Perform arithmetic and logical operations.
- Calculate the ALU result.
- Evaluate branch conditions.
- Generate branch-related control signals.
- Pass the execution result to the appropriate destination.

Important signals include:

- `$instr_e`
- `$valid_e`
- `$operand1`
- `$operand2`
- `$alu_result`
- `$taken_br`

## Waterfall Diagram

A waterfall diagram represents how instructions move through different pipeline stages over successive clock cycles.

In a three-stage pipeline, different instructions can occupy Fetch, Decode and Execute simultaneously.

Example of instruction progression:

| Clock Cycle | Fetch | Decode | Execute |
|---|---|---|---|
| Cycle 1 | Instruction 1 | - | - |
| Cycle 2 | Instruction 2 | Instruction 1 | - |
| Cycle 3 | Instruction 3 | Instruction 2 | Instruction 1 |
| Cycle 4 | Instruction 4 | Instruction 3 | Instruction 2 |
| Cycle 5 | Instruction 5 | Instruction 4 | Instruction 3 |

This illustrates how pipelining allows multiple instructions to be processed at the same time.

<img width="1730" height="900" alt="Screenshot 2026-12-29 192444" src="https://github.com/user-attachments/assets/3f1da874-dbad-4a57-b901-c15a14e3da32" />

## Pipeline Validity

Pipeline validity indicates whether a pipeline stage contains a meaningful instruction.

The `$valid` signal is used to track valid instructions as they move through the pipeline.

### Validity Conditions

- During reset, `$valid` is set to `0`.
- When `$start` is asserted, `$valid` is set to `1`.
- Otherwise, the validity signal is propagated through the pipeline using the required delay.

The pipeline uses validity signals such as:

| Signal | Purpose |
|---|---|
| `$valid` | Valid instruction in Fetch |
| `$valid_d` | Valid instruction in Decode |
| `$valid_e` | Valid instruction in Execute |
| `$valid_taken_br` | Indicates a valid taken branch |

The validity signal prevents invalid pipeline entries from being treated as actual instructions.

## Register File and Execution

The register file stores the processor's general-purpose registers and provides operands required for instruction execution.

During the Decode stage:

- Source register addresses are identified.
- Register values are read.
- The required operands are prepared for execution.

During the Execute stage:

- Operands are selected.
- The ALU performs the required operation.
- The execution result is generated.

Register-file write operations must be qualified with the appropriate instruction validity and control conditions so that invalid pipeline entries do not cause unwanted register updates.

## Hazard Detection

A pipeline hazard occurs when an instruction cannot proceed normally because of a dependency or a change in program flow.

The main types of hazards discussed are:

### 1. Data Hazard

A data hazard occurs when an instruction requires a result that is being generated by an earlier instruction.

Example:

```text
Instruction 1: ADD x3, x1, x2
Instruction 2: SUB x4, x3, x5
```

The second instruction depends on the value of `x3` produced by the first instruction.

The processor must handle this dependency to ensure the correct result is used.

<img width="1680" height="900" alt="Screenshot 2026-12-29 193048" src="https://github.com/user-attachments/assets/3be0b9ba-6167-4522-ad2a-1d8522f3c3c8" />

### 2. Control Hazard

A control hazard occurs when the next instruction address depends on the outcome of a branch instruction.

When a branch is taken, the normal instruction sequence may need to be changed.

Important signals:

| Signal | Purpose |
|---|---|
| `$data_hazard` | Represents data hazard detection |
| `$control_hazard` | Represents control hazard detection |

## Forwarding Logic

Forwarding is a technique used to provide execution results directly to dependent instructions without waiting for the result to be written back to the register file.

It helps reduce unnecessary pipeline stalls caused by data dependencies.

The forwarding logic uses:

- `$forward_a` – Controls forwarding for the first operand.
- `$forward_b` – Controls forwarding for the second operand.

Example forwarding selection:

| Select Value | Meaning |
|---|---|
| `00` | No forwarding |
| `01` | Forward from the previous stage |
| `10` | Forward from an earlier stage |

Forwarding helps the processor use the latest available operand values during execution.

## Branch Handling and Pipeline Flush

Branch instructions can change the normal sequence of instruction execution.

When a branch is taken:

1. The branch condition is evaluated.
2. The branch target address is selected.
3. The Program Counter is redirected.
4. Incorrect instructions in the pipeline are invalidated.

Important signals:

| Signal | Purpose |
|---|---|
| `$taken_br` | Indicates that a branch is taken |
| `$valid_taken_br` | Indicates a valid taken branch |
| `$flush` | Invalidates instructions that should not continue through the pipeline |

The valid taken branch condition is qualified using the instruction validity signal:

```text
$valid_taken_br = $valid && $taken_br
```

This ensures that branch handling is associated with a valid instruction.

## Makerchip Lab Implementation

The Day 5 lab was implemented using Makerchip M5 and TL-Verilog.

The implementation focused on creating the three-stage pipeline and observing its behavior through the generated design diagram and simulation waveform.

### Lab Work Performed

- Created a separate Makerchip file for the Day 5 implementation.
- Worked with the Fetch stage at `@0`.
- Implemented the Decode stage at `@1`.
- Implemented the Execute stage at `@2`.
- Added pipeline instruction and PC signals.
- Worked with pipeline validity signals.
- Included data hazard and control hazard signals.
- Worked with forwarding selection signals.
- Included branch-related signals and flush logic.
- Generated and inspected the Makerchip design diagram.
- Ran the simulation and examined the waveform.

## Makerchip Design Diagram

The Makerchip diagram provides a visual representation of the implemented pipeline.

It shows the three main stages and the connections between them.

The diagram helps understand:

- How instructions move from Fetch to Decode and Execute.
- How PC and instruction information are passed between stages.
- How pipeline validity is maintained.
- How hazard-related signals are represented.
- How forwarding signals are connected.
- How branch handling and flush logic are included.

The diagram provides an overall view of the pipeline structure and the relationship between its different signals.

<img width="1910" height="900" alt="Screenshot 2026-12-30 193143" src="https://github.com/user-attachments/assets/966b27af-def3-4fc2-a6c7-0332f188688c" />

## Simulation and Waveform Analysis

After implementing the pipeline, the design was simulated in Makerchip.

The waveform helps observe the behavior of signals over successive clock cycles.

### Signals Observed

| Signal | What it represents |
|---|---|
| Clock | Controls pipeline progression |
| Reset | Initializes the pipeline |
| `$pc` | Program Counter |
| `$instr` | Fetched instruction |
| `$instr_d` | Instruction in Decode |
| `$instr_e` | Instruction in Execute |
| `$valid` | Fetch-stage validity |
| `$valid_d` | Decode-stage validity |
| `$valid_e` | Execute-stage validity |
| `$alu_result` | ALU execution result |
| `$data_hazard` | Data dependency indication |
| `$control_hazard` | Control dependency indication |
| `$forward_a` | First operand forwarding selection |
| `$forward_b` | Second operand forwarding selection |
| `$taken_br` | Branch outcome |
| `$flush` | Pipeline flush indication |

### Waveform Observations

- The clock controls the progression of pipeline stages.
- Reset initializes the design.
- The PC determines the instruction being fetched.
- Instruction signals show the movement of instructions through the pipeline.
- Validity signals indicate whether pipeline stages contain valid instructions.
- The ALU result represents the execution output.
- Hazard and forwarding signals represent pipeline dependency handling.
- Branch and flush signals represent branch-related pipeline control.

The waveform provides a cycle-by-cycle view of the pipeline and helps understand the relationship between the different stages.

<img width="1918" height="900" alt="Screenshot 2026-12-30 193409" src="https://github.com/user-attachments/assets/9295a79c-ae1e-4958-a1f5-986961788821" />

<img width="1918" height="900" alt="Screenshot 2026-12-30 193206" src="https://github.com/user-attachments/assets/1137051c-7699-4290-95e5-b925da7fe8dd" />

## Key Learnings

- Understood the concept of CPU pipelining.
- Learned the three-stage pipeline architecture.
- Understood Fetch, Decode and Execute operations.
- Learned how to read pipeline waterfall diagrams.
- Understood the purpose of pipeline validity signals.
- Learned about register-file access and execution.
- Understood data hazards and control hazards.
- Learned the purpose of forwarding logic.
- Understood branch handling and pipeline flushing.
- Practiced implementing and simulating pipeline logic in Makerchip.
- Learned to inspect design diagrams and simulation waveforms.

## Conclusion

This lab introduced the concepts involved in developing a pipelined RISC-V CPU microarchitecture.

The three-stage pipeline demonstrates how instructions move through Fetch, Decode and Execute stages. The session also covered waterfall diagrams, pipeline validity, register-file access, data hazards, control hazards, forwarding, branch handling and pipeline flushing.

Through Makerchip M5 implementation, design visualization and waveform analysis, the lab provided practical exposure to pipelined processor architecture and its control signals.
