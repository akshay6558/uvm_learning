# Checkpoint 08: SystemVerilog Assertions and Coverage

Test your understanding of SystemVerilog Assertions and Coverage.

## Question 1: Immediate vs. Concurrent Assertions
Describe the primary difference between an immediate assertion and a concurrent assertion. Where is each typically used?

**Your Answer:**
[Write your answer here]

## Question 2: Property Syntax
Write a concurrent assertion property named `p_grant_after_req` that checks: If signal `req` goes high, signal `gnt` must go high exactly 2 clock cycles later. Assume a `clk` signal is available.

**Your Answer:**
[Write your answer here]

## Question 3: Functional Coverage Purpose
In an AXI testbench, you have tested thousands of random write and read transactions, and the test passes without any data mismatches. However, the functional coverage report shows only 30% coverage. What does this indicate, and why is coverage important?

**Your Answer:**
[Write your answer here]

## Question 4: Covergroups and Coverpoints
You have a transaction with a 2-bit `burst_type` signal. You define a covergroup with a coverpoint for `burst_type` but do not specify any bins. What bins will SystemVerilog automatically create for this coverpoint?

**Your Answer:**
[Write your answer here]

## Question 5: Defining Bins
You have a 32-bit `address` in your transaction. You want to track coverage specifically for three scenarios:
1. The lowest address block (`0x0000_0000` to `0x0000_FFFF`).
2. The middle address block (`0x8000_0000` to `0x8000_FFFF`).
3. The highest address block (`0xFFFF_0000` to `0xFFFF_FFFF`).
Write the coverpoint definition within a covergroup, including the explicit bins for these ranges.

**Your Answer:**
[Write your answer here]
