# Signed Number Representation 

> "Understanding how computers represent positive and negative numbers is a fundamental step in learning computer architecture."

## Introduction

In this lesson, I learned how computers represent signed numbers using binary representation. Unlike unsigned numbers, signed numbers can represent both positive and negative values.

I explored how RISC-V uses 64-bit doublewords and how the **Two's Complement** method is used to represent negative numbers.

## Topics Covered

- 64-bit doubleword representation
- Signed and unsigned numbers
- Most Significant Bit (MSB)
- Positive number representation
- Negative number representation
- Two's Complement
- Inverting bits and adding 1
- Signed 64-bit number range

---

## 1. Understanding Signed Numbers

Computers represent numerical values using binary digits (`0` and `1`).

- **Unsigned numbers** represent zero and positive values.
- **Signed numbers** represent both positive and negative values.

In the 64-bit RISC-V representation discussed in this lesson, a doubleword contains 64 bits.

## 2. Most Significant Bit (MSB)

The Most Significant Bit (MSB) is the leftmost bit in a binary number.

For signed number representation using Two's Complement:

- MSB `0` indicates a non-negative number.
- MSB `1` indicates a negative number.

The remaining bits participate in representing the number's value.

<img width="1900" height="863" alt="Screenshot 2026-12-14 210929" src="https://github.com/user-attachments/assets/72686305-1147-4708-82cf-7b908cce6310" />

## 3. Positive Number Representation

Positive numbers are represented using their ordinary binary representation.

For a 64-bit signed number, the MSB is `0`.

For example:

- Decimal `+2` is represented as a 64-bit binary value ending in `10`.
- The remaining leading bits are padded with zeros.

## 4. Negative Number Representation

Negative numbers are represented using the **Two's Complement** method.

To obtain the Two's Complement of a binary number:

1. Write the binary representation of the positive number.
2. Invert every bit (`0` becomes `1`, and `1` becomes `0`).
3. Add `1` to the inverted binary value.

This produces the Two's Complement representation of the negative number.

<img width="1900" height="668" alt="Screenshot 2026-12-14 211002" src="https://github.com/user-attachments/assets/e8ca8c91-31b3-4a3b-9ba6-112c76a3f77b" />

## 5. Understanding Two's Complement with Examples

### Example 1: +2 and -2

The 64-bit representation of `+2` contains leading zeros and ends in `10`.

To represent `-2`, invert the bits of `+2` and add `1`.

This demonstrates how the same number of bits can represent both positive and negative values.

<img width="1900" height="857" alt="Screenshot 2026-12-14 211034" src="https://github.com/user-attachments/assets/bcee9d1f-3064-4d97-a148-5fc896405e23" />

### Example 2: Representing -2

A negative binary number can also be understood using its weighted bit positions.

In a 64-bit Two's Complement representation, the MSB has a negative weight of `-2^63`, while the remaining bit positions have positive weights.

The value can also be obtained by inverting the positive number's bits and adding `1`.

<img width="1900" height="860" alt="Screenshot 2026-12-14 211106" src="https://github.com/user-attachments/assets/8eade3ae-44be-439d-b090-7fede90b20e6" />

## 6. Signed 64-bit Number Range

A 64-bit signed integer using Two's Complement can represent values in the following range:

- **Minimum value:** `-2^63`
- **Maximum value:** `2^63 - 1`

Therefore, the signed 64-bit range is:

`-9,223,372,036,854,775,808` to  
`+9,223,372,036,854,775,807`

The positive and negative values are distinguished by the MSB when interpreted as signed Two's Complement values.

<img width="1900" height="855" alt="Screenshot 2026-12-14 211154" src="https://github.com/user-attachments/assets/da90b871-7a96-4b11-b020-16af9c87308d" />

## 7. Key Learnings

Through this lesson, I understood:

- The difference between signed and unsigned number representation.
- How a 64-bit doubleword stores binary data.
- The role of the Most Significant Bit (MSB).
- How positive numbers are represented in binary.
- How negative numbers are represented using Two's Complement.
- Why we invert the bits and add `1` to obtain a negative number.
- The range of signed 64-bit integers.

## Session Summary

This lesson helped me understand how RISC-V represents positive and negative numbers using binary values. I learned the importance of the MSB and the Two's Complement method in signed number representation.

These concepts form an important foundation for understanding arithmetic operations and data representation in computer architecture.

---

<p align="center">
  <b>Learning the fundamentals of number representation in RISC-V ✨</b>
</p>
