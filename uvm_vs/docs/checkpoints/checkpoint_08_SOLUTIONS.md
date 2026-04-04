# Checkpoint 08 Solutions: Assertions and Coverage

## Question 1: Immediate vs. Concurrent Assertions
**What is the primary difference between an immediate assertion and a concurrent assertion? Where is each typically used?**

**Answer:**
Immediate assertions evaluate instantaneously like an `if` statement and are used inside procedural blocks (like functions or tasks) to check conditions at a specific moment in execution. Concurrent assertions evaluate over multiple clock cycles (temporal) and are used to verify protocols and timing relationships.

## Question 2: Implication Operators
**Explain the difference between `|->` and `|=>` in SystemVerilog Assertions.**

**Answer:**
- `|->` (Overlapping implication): Evaluates the right-hand side (RHS) on the **same** clock cycle that the left-hand side (LHS) evaluates to true.
- `|=>` (Non-overlapping implication): Evaluates the RHS on the **next** clock cycle after the LHS evaluates to true.

## Question 3: Code vs Functional Coverage
**If you achieve 100% line coverage in your RTL, why do you still need functional coverage?**

**Answer:**
Line coverage only tells you that every line of code was executed at least once. It does not guarantee that the design was exercised in all the interesting or required ways intended by the specification (e.g., executing a read operation while a write buffer is full). Functional coverage ensures that specific features, corner cases, and protocol states were actively tested.

## Question 4: Covergroups
**What is the purpose of the `cross` coverage construct in a covergroup? Give a practical example where it is useful.**

**Answer:**
`cross` coverage measures the cartesian product (combinations) of two or more coverpoints. It ensures that variables are not just tested independently, but in combination with each other.
*Example:* Testing an ALU. You might have one coverpoint for `operation` (ADD, SUB) and one for `operands` (zero, max, negative). Cross coverage ensures you tested `ADD with zero`, `ADD with max`, `SUB with negative`, etc., not just that you did an ADD at some point and used a zero at some other unrelated point.
