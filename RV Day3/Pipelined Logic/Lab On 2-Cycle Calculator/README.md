# Lab: Counter and Calculator in Pipeline

In this lab, I explored the implementation of a counter and calculator using TL-Verilog in Makerchip. I first implemented a basic pipelined calculator and counter, then modified the design to understand the working of a 2-cycle calculator.

### 1. Basic Counter and Calculator Implementation

I started by implementing a calculator and counter inside a TL-Verilog pipeline named `|calc`.

The calculator performs four basic arithmetic operations:

- Addition (`+`)
- Subtraction (`-`)
- Multiplication (`*`)
- Division (`/`)

Two 32-bit input operands are used:

- `$val1` – First operand
- `$val2` – Second operand

A 2-bit control signal `$op` selects the required arithmetic operation.

| `$op` | Operation |
|:---:|---|
| `00` | Addition |
| `01` | Subtraction |
| `10` | Multiplication |
| `11` | Division |

A multiplexer selects the corresponding result and assigns it to `$out`. Division by zero is handled by returning zero.

I also implemented a 32-bit counter that increments with each clock cycle and resets when the reset signal is asserted.

**Pipeline organization:**

- **Stage `@0`:** Input operands and operation selection.
- **Stage `@1`:** Arithmetic operations, output selection, and counter logic.

**Basic Counter and Calculator – Makerchip Implementation**

<img width="1918" height="1000" alt="Screenshot 2026-12-26 083150" src="https://github.com/user-attachments/assets/8fb56362-19dd-4fbc-9627-5ef6206bb0c8" />


<img width="1918" height="1000" alt="Screenshot 2026-12-26 083207" src="https://github.com/user-attachments/assets/51e3966f-184e-4b66-a294-ebbf00f6a779" />


### 2. Lab: 2-Cycle Calculator

After completing the basic implementation, I modified the calculator according to the 2-cycle calculator lab.

The objective was to organize the calculation across pipeline stages and perform calculations on alternate cycles.

The following modifications were introduced:

1. **Output alignment:** Changed the alignment of `$out` to support calculation on alternate cycles.
2. **Single-bit counter:** Replaced the 32-bit counter with a single-bit counter to indicate alternate cycles.
3. **Valid signal:** Introduced `$valid` to control the output and clear alternate outputs.
4. **Output multiplexer retiming:** Moved the output multiplexer to stage `@2` to improve the pipeline timing organization.

**Updated Pipeline Organization:**

- **Stage `@0`:** Input operands and operation selection.
- **Stage `@1`:** Arithmetic operations and counter logic.
- **Stage `@2`:** Retimed output multiplexer.

**2-Cycle Calculator – Makerchip Code and Waveform**

```
\TLV
   $reset = *reset;

   |calc
      @0
         // Inputs
         $op[1:0] = *cyc_cnt[1:0];
         $val1[31:0] = *cyc_cnt;
         $val2[31:0] = 32'd5;

      @1
         // Arithmetic operations
         $add[31:0] = (>>1$val1) + (>>1$val2);
         $sub[31:0] = (>>1$val1) - (>>1$val2);
         $mul[31:0] = (>>1$val1) * (>>1$val2);
         $div[31:0] = ((>>1$val2) != 0) ?
                       ((>>1$val1) / (>>1$val2)) : 32'b0;

         // Single-bit counter
         $cnt = $reset ? 1'b0 : !(>>1$cnt);

         // Valid signal
         $valid = $cnt;

      @2
         // Output multiplexer
         $out[31:0] =
            (>>1$valid) ?
               ((>>2$op == 2'b00) ? (>>1$add) :
                (>>2$op == 2'b01) ? (>>1$sub) :
                (>>2$op == 2'b10) ? (>>1$mul) :
                (>>1$div)) : 32'b0;

   *passed = *cyc_cnt > 20;
   *failed = 1'b0;

\SV
   endmodule

```

<img width="1918" height="1000" alt="Screenshot 2026-12-26 083435" src="https://github.com/user-attachments/assets/34fc8651-2e74-461a-a4de-79e3de2d1a86" />

**2-Cycle Calculator – Pipeline Diagram**

<img width="1918" height="1000" alt="Screenshot 2026-12-26 083455" src="https://github.com/user-attachments/assets/57d9c7d8-3e90-499c-ab42-582f758f1dc9" />

### 3. Simulation and Verification

I used Makerchip to examine both implementations through its LOG, DIAGRAM, and WAVEFORM views.

The diagram helped me understand the arrangement of pipeline stages and the connections between arithmetic operations, counter logic, and the output multiplexer.

The waveform view helped me observe signal transitions across clock cycles, including the counter, valid signal, and calculator output.

### 4. Understanding the Pipeline Diagram and Waveform

After implementing both calculators, I explored the DIAGRAM and WAVEFORM views in Makerchip to understand how the signals move through the pipeline and how their values change across clock cycles.

#### A. Understanding the Pipeline Diagram

The pipeline diagram helped me understand how the calculator is divided into different stages and how signals are connected.

**Basic Counter and Calculator:**

- At stage `@0`, the input operands `$val1` and `$val2` are assigned, and `$op` determines which arithmetic operation is selected.
- At stage `@1`, the four arithmetic operations are performed.
- The output multiplexer selects one of the arithmetic results based on `$op` and produces `$out`.
- The counter logic is also included in the pipeline.

**2-Cycle Calculator:**

- The calculation is organized across multiple pipeline stages.
- Stage `@0` handles the input operands and operation selection.
- Stage `@1` performs the arithmetic operations.
- Stage `@2` contains the retimed output multiplexer.
- The single-bit counter and `$valid` signal help control the alternate-cycle output behavior.

From the diagram, I understood that pipeline stages organize the calculation into separate steps. Retiming the output multiplexer changes the stage in which the final result is selected.

#### B. Understanding the Waveform Values

The waveform helped me understand how the input values, operation selector, counter, valid signal, and output change with clock cycles.

**1. Input Operands**

- `$val1[31:0]` represents the first 32-bit operand.
- `$val2[31:0]` represents the second 32-bit operand.
- In my basic implementation, `$val1` is obtained from the cycle counter, while `$val2` is assigned the constant value `5`.

**2. Operation Selector – `$op[1:0]`**

The 2-bit signal `$op` selects one of the four arithmetic operations.

| Binary Value | Selected Operation |
|:---:|---|
| `00` | Addition |
| `01` | Subtraction |
| `10` | Multiplication |
| `11` | Division |

I understood that the two bits can represent four different operation selections.

**3. Arithmetic Results**

The calculator generates separate results for each operation:

- `$add[31:0]` – Addition result.
- `$sub[31:0]` – Subtraction result.
- `$mul[31:0]` – Multiplication result.
- `$div[31:0]` – Division result.

For example, if the operands are `10` and `5`, the expected integer results are:

| Operation | Calculation | Result |
|---|---|---:|
| Addition | `10 + 5` | `15` |
| Subtraction | `10 - 5` | `5` |
| Multiplication | `10 × 5` | `50` |
| Division | `10 / 5` | `2` |

These are illustrative values to understand the arithmetic operations.

**4. Calculator Output – `$out[31:0]`**

I understood that `$out` contains the result selected by the output multiplexer.

The value of `$op` determines which arithmetic result is passed to `$out`. If the division operand is zero, the design returns zero instead of performing division by zero.

**5. Counter**

In the basic implementation, the counter is 32 bits wide and increments with clock cycles. The reset signal initializes the counter to zero.

In the 2-cycle calculator, the counter is changed to a single bit. I understood that a single-bit counter can represent two states (`0` and `1`), which can be used to distinguish alternate cycles.

**6. Valid Signal – `$valid`**

The `$valid` signal is used to indicate whether the calculator output should be considered valid.

In the 2-cycle calculator, it is used to control the alternate-cycle output behavior and clear outputs on cycles when a valid result is not intended.

**7. Output Multiplexer Retiming**

In the basic calculator, the output multiplexer is placed at stage `@1`.

In the modified 2-cycle calculator, it is moved to stage `@2`. From this change, I understood how moving a logic operation to a later pipeline stage changes the organization and timing of the pipeline.

#### C. What I Understood from the Waveform

By observing the waveform, I learned how to follow a signal from one clock cycle to another.

- I could identify the input operands and operation selector.
- I could understand how the binary value of `$op` represents different arithmetic operations.
- I could observe the arithmetic result signals and the selected output.
- I could follow the counter values as they change across clock cycles.
- I could understand the role of `$valid` in controlling the output.
- I could relate the signal transitions in the waveform to the stages shown in the pipeline diagram.

Overall, the DIAGRAM view helped me understand **where the operations take place**, while the WAVEFORM view helped me understand **how the signal values change over time**.

### 5. Key Learnings

Through this lab, I learned:

- Implementing addition, subtraction, multiplication, and division using TL-Verilog.
- Selecting arithmetic operations using a multiplexer.
- Understanding counter implementation in a pipeline.
- Organizing calculator logic across multiple pipeline stages.
- Using a single-bit counter for alternate-cycle control.
- Understanding the purpose of valid signals.
- Retiming an output multiplexer to a later pipeline stage.
- Interpreting binary and decimal values in Makerchip waveforms.
- Relating pipeline diagrams to actual signal transitions.
- Analyzing pipeline behavior using Makerchip's DIAGRAM and WAVEFORM views.

### Conclusion

This lab helped me understand the design and modification of a pipelined calculator using TL-Verilog. By progressing from the basic counter and calculator to the 2-cycle calculator, I gained practical experience with arithmetic operations, pipeline stages, counters, valid signals, and output multiplexer retiming. Observing the diagram and waveform also helped me connect the logical pipeline structure with the actual behavior of signals across clock cycles.

