# Checkpoint 08: SystemVerilog Assertions & Coverage - SOLUTIONS

## Questions & Solutions

**Q1: What is the difference between an immediate assertion and a concurrent assertion?**

**Solution:**
- *Immediate Assertion:* Evaluated sequentially in procedural code, just like an `if` statement. It checks the condition immediately when the code execution reaches that line.
- *Concurrent Assertion:* Evaluated continuously over time, synchronized to a specific clocking event (e.g., `posedge clk`). It can evaluate sequences of events over multiple clock cycles.

---

**Q2: What does the implication operator `|->` mean in a SystemVerilog property? How does it differ from `|=>`?**

**Solution:**
Both are implication operators (if LHS is true, check RHS).
- `|->` (Overlapped implication): The RHS is evaluated starting on the *same* clock cycle that the LHS matched.
- `|=>` (Non-overlapped implication): The RHS is evaluated starting on the *next* clock cycle after the LHS matched (equivalent to `|-> ##1`).

---

**Q3: Explain the difference between Code Coverage and Functional Coverage.**

**Solution:**
- *Code Coverage:* A quantitative metric measured automatically by the simulator that tells you what lines, branches, or toggles in the RTL code were exercised during simulation. It answers "Did we execute the code?"
- *Functional Coverage:* A qualitative metric defined manually by the verification engineer (using covergroups/coverpoints) based on the test plan. It answers "Did we test the features and intent of the design?"

---

**Q4: In a covergroup, what is a "cross" and why is it useful?**

**Solution:**
A "cross" is a coverage component that calculates the Cartesian product (all possible combinations) of two or more coverpoints. It is useful for ensuring that combinations of features are tested together, such as ensuring that every possible `state` in a state machine has received every possible `command`.
