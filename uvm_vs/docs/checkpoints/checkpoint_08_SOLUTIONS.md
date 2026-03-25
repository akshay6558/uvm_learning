# Solutions: Checkpoint 08 - SystemVerilog Assertions & Coverage

---

### Question 1: Immediate vs Concurrent Assertions
What is the primary difference in how immediate and concurrent assertions are evaluated? In what block (e.g., `always_comb`, `property`) would you typically place each?

**Solution:**
-   **Immediate Assertions:** Evaluated like procedural statements based on the current simulation time. They check conditions at the exact moment they are executed. Placed in `always_comb`, `initial`, or functions/tasks.
-   **Concurrent Assertions:** Evaluated continuously over time, synchronized to a specific clock. They check temporal behavior across multiple cycles. They are defined using a `property` and asserted in a module or interface.

---

### Question 2: SVA Implication Operators
Explain the difference between the overlapped implication operator (`|->`) and the non-overlapped implication operator (`|=>`).

**Solution:**
-   **Overlapped (`|->`):** The consequent (right side) is evaluated on the *same* clock cycle that the antecedent (left side) evaluates to true.
-   **Non-overlapped (`|=>`):** The consequent is evaluated on the *next* clock cycle after the antecedent evaluates to true. It is equivalent to `|-> ##1`.

---

### Question 3: Writing an Assertion Property
Write a SystemVerilog property named `p_grant_after_req` that verifies the following rule:
- On the positive edge of `clk`, if `req` goes high (`$rose(req)`), then `gnt` must go high within 1 to 5 clock cycles.

**Solution:**
```systemverilog
property p_grant_after_req;
  @(posedge clk) $rose(req) |-> ##[1:5] $rose(gnt);
endproperty
```

---

### Question 4: Coverage Bins
You are creating a covergroup for a 4-bit variable `state`. Write the code for a coverpoint named `cp_state` that:
- Has a specific bin named `idle` for value `4'b0000`.
- Has an ignore bin named `reserved` for values `4'b1110` and `4'b1111`.
- Has an automatic bin max of 2 for the rest of the values.

**Solution:**
```systemverilog
cp_state: coverpoint state {
  bins idle = {4'b0000};
  ignore_bins reserved = {4'b1110, 4'b1111};
  option.auto_bin_max = 2; // Covers the remaining values
}
```
