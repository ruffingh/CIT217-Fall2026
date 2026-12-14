# CIT-217 Computer Organization Fall 2026

This is my repository that contains my work for CIT-217: Computer Architecture and MIPS Assembly. 


## Repository Introduction
This repository contains coursework and assembly language programs completed for **CIT-217**[cite: 1]. The course focuses on computer organization and low-level programming using **MIPS Assembly Language** in the MARS simulator[cite: 1]. The programs in this repository cover fundamental assembly concepts including memory management (`.data` and `.text` segments), system calls, arithmetic and bitwise operations, conditional branching, and machine-code translation[cite: 1, 2, 5, 6].

## Program Overview

* First MIPS Program (`CIT217_MIPSAssignment_Starter.asm`):** Introduces basic console input/output using MARS syscalls, string buffers (`.space`), and temporary registers to read and display a user's name and favorite number[cite: 1].
  
* Interactive ATM Simulation (`mod5.asm`):** Implements a menu-driven banking loop starting with a $500 balance[cite: 2]. Users can view their balance, deposit funds, or withdraw money, complete with input validation to prevent negative transactions or overdrafts[cite: 2].
  
* Polynomial & Algebraic Evaluators (`HW 4 Number 3_ part A.asm` & `HW Number 3 part B.asm`):** Evaluates multi-term mathematical expressions such as $x^3 + 2x^2 + 3x + 4$ and $(4x / 3) \times y$ using integer multiplication (`mul`), division (`div`), and register chaining[cite: 7, 9].
* **Bitwise Two's Complement & Shift Multiplication (`HW number 4 question 4.asm` & `HW 4 Question 5.asm`):** Demonstrates low-level data manipulation by computing a number's two's complement using only `xor` and `add`[cite: 8], as well as multiplying an integer by 15 using logical left shifts (`sll`) and subtraction (`sub`)[cite: 5].

* Machine Code Decoding (`HW 4 number 6.asm`):** Translates 32-bit hexadecimal machine instructions (R-type and I-type) back into their corresponding MIPS assembly instructions (`addi`, `ori`, `sub`, `srl`, and `and`)[cite: 6].

## What I Learned

* Register Management & Syscall Conventions:** I learned how to manage data across saved (`$s0`–`$s7`) and temporary (`$t0`–`$t9`) registers[cite: 2, 9], particularly saving return values from `$v0` before loading subsequent syscall codes so input data is not overwritten[cite: 1].

* Control Flow & Bit-Level Arithmetic:** Working without high-level `if/else` statements or `while` loops taught me how to structure program logic using labels, unconditional jumps (`j`), and conditional branch instructions (`beq`, `blez`, `bgt`)[cite: 2]. I also gained a deeper understanding of how computers perform math at the hardware level using bit shifts and logical operations[cite: 5, 8].

## Reflection
One of the biggest accomplishments in this coursework was building the ATM program, where combining loops, multiple branch conditions, and edge-case error handling brought all the foundational MIPS concepts together into a functional application[cite: 2]. A key challenge early on was adjusting to the step-by-step nature of register tracking compared to high-level languages, though recognizing the recurring patterns made the workflow much smoother[cite: 1]. Moving forward, I would like to explore procedures, stack frame management (`$sp`), and recursive function calls in MIPS.
