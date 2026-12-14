# 64-bit Number System For Unsigned Numbers

> "Every number inside a computer is represented using binary — a language of 0s and 1s."

## Introduction

In this session, I learned how numbers are represented inside a computer system and how RISC-V works with binary data.

Humans commonly understand numbers using the decimal number system, whereas computers use the binary number system. Understanding number representation is important for learning computer architecture and the RISC-V ISA.

## Topics Covered

- Decimal and Binary Number Systems
- Integer and Floating-Point Operations
- Representation of 64-bit Numbers
- Bits, Bytes, Words and Doublewords
- MSB and LSB
- Binary Number Patterns
- Positional Value of Binary Numbers
- Unsigned Number Range in RV64

---

## 1. Decimal and Binary Number Systems

Humans understand numbers using the **decimal number system**, which uses digits from 0 to 9.

Computers understand and process information using the **binary number system**, which uses only two digits:

- `0` – Low or OFF
- `1` – High or ON

In RISC-V implementation, binary information is processed by digital hardware.

The course illustration also introduces different arithmetic operations:

- Integer addition
- Floating-point addition
- Integer multiplication and division
- Floating-point multiplication and division

<img width="1900" height="1070" alt="Screenshot 2026-12-14 074516" src="https://github.com/user-attachments/assets/50e33183-b8a8-4046-81f9-d88e6ccb431d" />

## 2. Representation of a 64-bit Number

A number can be represented in binary using a sequence of bits.

In the example discussed in the session, a decimal number is converted into its binary representation.

The binary representation contains **64 bits**, divided into two groups:

- Upper 32 bits: Bit positions 63 to 32
- Lower 32 bits: Bit positions 31 to 0

Each bit has a position, starting from bit 0 on the right and increasing towards bit 63 on the left.

<img width="1900" height="650" alt="Screenshot 2026-12-14 074605" src="https://github.com/user-attachments/assets/54716225-ac34-4679-8eda-92ae8909b060" />

## 3. Bits, Bytes, Words and Doublewords

A computer represents data using different groups of bits.

The following terms are important:

| Term | Size |
|---|---:|
| Bit | 1 binary digit |
| Byte | 8 bits |
| Word | 4 bytes (32 bits) |
| Doubleword | 8 bytes (64 bits) |

A 64-bit doubleword can be divided into:

- Two 32-bit words
- Eight 8-bit bytes

### MSB and LSB

- **MSB (Most Significant Bit):** The leftmost bit in a binary number.
- **LSB (Least Significant Bit):** The rightmost bit in a binary number.

For a 64-bit value, the bit positions range from 63 to 0.

<img width="1900" height="820" alt="Screenshot 2026-12-14 074733" src="https://github.com/user-attachments/assets/fc68045c-bf91-4171-9c92-534fb69df9ed" />

## 4. Binary Number Patterns

Each bit can have only two possible values: `0` or `1`.

The total number of patterns that can be represented using `n` bits is:

\[
2^n
\]

Examples:

| Number of Bits | Total Patterns | Unsigned Range |
|---:|---:|---:|
| 2 bits | \(2^2 = 4\) | 0 to 3 |
| 3 bits | \(2^3 = 8\) | 0 to 7 |
| 4 bits | \(2^4 = 16\) | 0 to 15 |
| 64 bits | \(2^{64}\) | 0 to \(2^{64}-1\) |

As the number of bits increases, the number of possible binary patterns also increases.

<img width="1900" height="860" alt="Screenshot 2026-12-14 074831" src="https://github.com/user-attachments/assets/039cd96d-0fc6-4060-a729-23748b2b1e72" />

## 5. Positional Value of Binary Numbers

Each bit in a binary number has a positional weight based on powers of 2.

Starting from the rightmost bit:

- Bit 0 has a weight of \(2^0\).
- Bit 1 has a weight of \(2^1\).
- Bit 2 has a weight of \(2^2\).
- This continues up to the most significant bit.

The decimal value of an unsigned binary number is calculated by adding the positional weights of all the bits that contain `1`.

For example:

\[
(1011)_2
\]

\[
= (1 \times 2^3) + (0 \times 2^2)
+ (1 \times 2^1) + (1 \times 2^0)
\]

\[
= 8 + 0 + 2 + 1 = 11
\]

Therefore:

\[
(1011)_2 = (11)_{10}
\]

<img width="1900" height="547" alt="Screenshot 2026-12-14 074902" src="https://github.com/user-attachments/assets/422ac67b-741d-483f-902f-145c6114f19b" />

## 6. Unsigned Number Range in RV64

In RV64, a doubleword contains 64 bits.

For an unsigned 64-bit number, all possible bit patterns represent non-negative values.

The minimum value is:

\[
0
\]

The maximum value is:

\[
2^{64}-1
\]

Therefore, the unsigned 64-bit range is:

\[
0 \text{ to } 18,446,744,073,709,551,615
\]

This means that an RV64 doubleword can represent \(2^{64}\) different unsigned values.

<img width="1900" height="486" alt="Screenshot 2026-12-14 075006" src="https://github.com/user-attachments/assets/94cd2aa8-5310-4da4-9740-d58c212fdb5d" />

---

## Key Learnings

Through this session, I understood:

- The difference between decimal and binary number systems.
- How computers represent numbers using binary digits.
- How a 64-bit number is divided into two 32-bit groups.
- The relationship between bits, bytes, words and doublewords.
- The meaning of MSB and LSB.
- How the number of possible patterns is calculated using \(2^n\).
- How binary positional weights are used to calculate decimal values.
- The unsigned number range supported by a 64-bit representation.

## Session Summary

This session helped me understand the fundamentals of unsigned number representation and how binary values are organized inside a computer.

I learned that RV64 uses 64-bit values and that an unsigned 64-bit number can represent values from 0 to \(2^{64}-1\).

These concepts form an important foundation for understanding RISC-V architecture and digital systems.

---

<p align="center">
  Learning the fundamentals of binary representation in RISC-V.
</p>
