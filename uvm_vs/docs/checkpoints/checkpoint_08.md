# Checkpoint 08: SystemVerilog Assertions & Coverage

Test your knowledge on the foundational concepts covered in Phase 0. Write your answers below each question.

---

### Question 1: Immediate vs Concurrent Assertions
What is the primary difference in how immediate and concurrent assertions are evaluated? In what block (e.g., `always_comb`, `property`) would you typically place each?

**Your Answer:**
[Type your answer here]

---

### Question 2: SVA Implication Operators
Explain the difference between the overlapped implication operator (`|->`) and the non-overlapped implication operator (`|=>`).

**Your Answer:**
[Type your answer here]

---

### Question 3: Writing an Assertion Property
Write a SystemVerilog property named `p_grant_after_req` that verifies the following rule:
- On the positive edge of `clk`, if `req` goes high (`$rose(req)`), then `gnt` must go high within 1 to 5 clock cycles.

**Your Answer:**
[Type your answer here]

---

### Question 4: Coverage Bins
You are creating a covergroup for a 4-bit variable `state`. Write the code for a coverpoint named `cp_state` that:
- Has a specific bin named `idle` for value `4'b0000`.
- Has an ignore bin named `reserved` for values `4'b1110` and `4'b1111`.
- Has an automatic bin max of 2 for the rest of the values.

**Your Answer:**
[Type your answer here]
