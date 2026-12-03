<div align="center">

# MIPS Assembly Programs Collection

**Four MIPS32 Assembly programs for the MARS simulator covering IEEE-754 Coprocessor 1 floating-point math, iterative subroutine factorial calculation, stack-safe insertion sorting with a leaf `swap` helper, and byte-level `strcpy`.**

[![MIPS](https://img.shields.io/badge/Assembly-MIPS32%20(MARS)-00599C?style=for-the-badge)](Sort.asm)
[![FPU](https://img.shields.io/badge/Coprocessor%201-IEEE--754%20Double-10b981?style=for-the-badge)](F%20to%20C.asm)
[![Subroutines](https://img.shields.io/badge/Programs-4%20Modules-38bdf8?style=for-the-badge)](String%20copy.asm)

</div>

---

## Programs Inventory

| Program | Concept / Architecture Focus | Key Instructions & Conventions | Syscalls Used | Source |
|---|---|---|---|---|
| **Fahrenheit to Celsius** | Coprocessor 1 IEEE-754 Double-Precision FPU | `(F - 32.0) * 5.0 / 9.0` via `ldc1`, `mov.d`, `add.d`, `mul.d`, `div.d` (`$f0–$f12`) | `4` (print str), `7` (read double), `3` (print double), `10` | [`F to C.asm`](F%20to%20C.asm) |
| **Factorial Calculator** | Integer arithmetic, input guard & subroutine call | Checks `bgez` for non-negative integers; iterative `jal factorial` loop (`mul`, `subi`, `bnez`) | `4` (print str), `5` (read int), `1` (print int), `10` | [`Factorial.asm`](Factorial.asm) |
| **Array Insertion Sort** | Nested subroutines, 20-byte stack frame & leaf function | Reads 5 ints into `arr: .space 20`; `sort` preserves `$ra, $s0–$s3` on `$sp`, calls leaf `swap(v, k)` | `4` (print str), `5` (read int), `1` (print int), `10` | [`Sort.asm`](Sort.asm) |
| **String Copy (`strcpy`)** | Character arrays & stack-preserved index register | Reads string (`max 20`), copies bytes until NUL using `lbu` / `sb`, preserves `$s0` (`4($sp)`) | `4` (print str), `8` (read str), `10` | [`String copy.asm`](String%20copy.asm) |

---

## Stack & Subroutine Design (`Sort.asm`)

```mermaid
flowchart LR
  Main["main<br/>Read 5 integers into arr (.space 20)"] --> Sort["jal sort($a0=&arr, $a1=5)<br/>Allocate 20B Frame ($ra, $s0..$s3)"]
  Sort --> Outer["Outer i = 0..n-1<br/>Inner j = i-1..0 while v[j+1] < v[j]"]
  Outer -->|Needs swap| Swap["jal swap($a0=v, $a1=j)<br/>Leaf procedure · swaps v[k], v[k+1]"]
  Swap --> Outer
  Outer -->|Done| Print["Restore $sp & Print Sorted Array"]
```

> **Usage Notes:**
> - In [`Factorial.asm`](Factorial.asm), negative inputs are rejected cleanly; pass positive integers (`n >= 1`) as the `bnez` post-decrement check wraps if passed `0`.
> - Ensure **MARS** has `Permit extended (pseudo) instructions and formats` enabled (default) for `subi`, `blt`, `bgez`, and `move`.

---

## Repository Structure

```text
MIPS-Assembly-Programs/
├── F to C.asm         # Double-precision Fahrenheit -> Celsius FPU converter
├── Factorial.asm      # Input-validated integer factorial subroutine
├── Sort.asm           # 5-integer array insertion sort + leaf swap procedure
├── String copy.asm    # Byte-level strcpy subroutine (lbu / sb)
└── README.md
```

---

## Running in MARS

1. Open **MARS** (MIPS Assembler and Runtime Simulator).
2. Open any `.asm` file above (`File -> Open`).
3. Assemble with **F3** and run with **F5**, providing console inputs in the **Run I/O** pane.

---

## Author

**Mohamed Emad Fawzy**  
GitHub: [@Mo-3mad](https://github.com/Mo-3mad) · LinkedIn: [moo-emad](https://linkedin.com/in/moo-emad)
