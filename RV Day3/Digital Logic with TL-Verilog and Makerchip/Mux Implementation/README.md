# Basic MUX Implementation

> "A Multiplexer selects one input from multiple inputs and forwards it to a single output."

## Overview

In this section, I learned about the **Multiplexer (MUX)** and its implementation using logic gates and Verilog. A Multiplexer is a combinational digital circuit that selects one of several input signals based on the value of its select signal.

The selected input is passed to the output, while the remaining inputs are not selected.

## 1. 2:1 Multiplexer

A 2:1 Multiplexer has two data inputs, one select input, and one output.

- **X1:** First data input
- **X2:** Second data input
- **S:** Select input
- **f:** Output

### Working Principle

The select input determines which data input is connected to the output.

| Select (S) | Output (f) |
|:---:|:---:|
| 0 | X2 |
| 1 | X1 |

- When `S = 0`, the output selects `X2`.
- When `S = 1`, the output selects `X1`.

### Boolean Expression

The 2:1 MUX can be represented using AND, OR, and NOT gates.

\[
f = (S \cdot X1) + (\overline{S} \cdot X2)
\]

### Verilog Implementation

The ternary operator (`? :`) is used to describe the selection operation.

```verilog
assign f = s ? X1 : X2;
```

Here:
- If `s` is 1, `f` gets the value of `X1`.
- If `s` is 0, `f` gets the value of `X2`.

### Logic Gate Implementation

A 2:1 MUX can also be constructed using two AND gates, one NOT gate, and one OR gate.

<img width="1600" height="980" alt="Screenshot 2026-12-21 193927" src="https://github.com/user-attachments/assets/db76fb80-92eb-4d88-be31-324c464fce45" />

*Figure 1: 2:1 Multiplexer symbol, Verilog representation, and implementation using logic gates.*

---

## 2. Chaining the Ternary Operator

I also learned how multiple selection conditions can be implemented by chaining ternary operators.

A chained ternary expression allows multiple inputs to be checked and selected based on different conditions.

### Verilog Implementation

Consider four inputs: `a`, `b`, `c`, and `d`.

The selection is performed using the conditions `sel[0]`, `sel[1]`, and `sel[2]`.

```verilog
assign f =
    sel[0] ? a :
    sel[1] ? b :
    sel[2] ? c :
             d;
```

### Equivalent Nested Representation

The same expression can also be written in nested form:

```verilog
assign f =
    sel[0] ? a :
        (sel[1] ? b :
            (sel[2] ? c : d));
```

### Selection Priority

The conditions are evaluated in order:

1. If `sel[0]` is 1, the output selects `a`.
2. Otherwise, if `sel[1]` is 1, the output selects `b`.
3. Otherwise, if `sel[2]` is 1, the output selects `c`.
4. If none of the conditions is 1, the output selects `d`.

**Important:** The first true condition gets priority. Therefore, this chained expression implements priority-based selection when multiple select conditions are active.

### Multiplexer Arrangement

The diagram also shows how multiple 2:1 multiplexers can be connected to implement the selection operation.

<img width="1600" height="1040" alt="Screenshot 2026-12-21 193946" src="https://github.com/user-attachments/assets/6c9e1c90-5eaa-4f0b-b218-ec851ba05142" />

*Figure 2: Chained ternary operator in Verilog and its equivalent multiplexer arrangement.*

---

## 3. Understanding the Ternary Operator

The ternary operator is a conditional operator in Verilog that selects one of two expressions based on a condition.

### Syntax

```verilog
condition ? expression_if_true : expression_if_false;
```

For example:

```verilog
assign out = sel ? a : b;
```

- When `sel = 1`, `out = a`.
- When `sel = 0`, `out = b`.

The ternary operator is useful for describing multiplexers and conditional data selection in combinational logic.

---

## 4. Key Learnings

Through this section, I understood:

- The purpose and working principle of a Multiplexer.
- How a 2:1 MUX selects between two input signals.
- How a select signal controls the output.
- How a MUX can be implemented using basic logic gates.
- How the ternary operator (`? :`) is used in Verilog.
- How multiple ternary operators can be chained to implement priority-based selection.
- How nested ternary expressions represent multiple selection conditions.
- How multiplexers can be connected to implement more complex selection logic.

---

## Conclusion

This section helped me understand how multiplexers perform data selection in digital circuits. I learned how a basic 2:1 MUX can be represented using logic gates and Verilog, and how chained ternary operators can be used to describe more complex selection logic.

These concepts are useful for understanding data routing and combinational logic implementation in RTL design.

