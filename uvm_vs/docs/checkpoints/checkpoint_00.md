# Checkpoint 00: SystemVerilog Basics

Test your understanding of the concepts covered in Phase 0.
Write your answers below each question.

## Q1: OOP Basics
What is the difference between a class, an object, and a handle in SystemVerilog?

**Your Answer:**
[Write answer here]

## Q2: Copy vs. Clone
Given the code below:
```systemverilog
Packet p1, p2;
p1 = new();
p2 = new p1;
```
If `p1` contains a handle `hdr` pointing to a `Header` object, what happens to `hdr` when `p2` is created? Are there two `Header` objects or one?

**Your Answer:**
[Write answer here]

## Q3: Data Structures
Which SystemVerilog data structure is most appropriate for a large sparse memory where only a few addresses are actually written to?

**Your Answer:**
[Write answer here]

## Q4: Assertions
Write a simple concurrent assertion property (in pseudo-code or SV) that checks: "If signal `valid` goes high, signal `ready` must be high in the exact same clock cycle."

**Your Answer:**
[Write answer here]

## Q5: Coverage
What is the purpose of `cross` coverage in a covergroup?

**Your Answer:**
[Write answer here]
