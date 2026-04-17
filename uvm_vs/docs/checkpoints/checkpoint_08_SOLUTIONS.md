# Checkpoint 08 Solutions: SystemVerilog Assertions & Coverage

## Answers

1. **What is the difference between an immediate assertion and a concurrent assertion?**
   - **Immediate:** Evaluated instantly like an `if` statement, placed inside procedural blocks (e.g., `always_comb`), and does not span across clock cycles.
   - **Concurrent:** Evaluated over time, synchronized to a clock event (e.g., `posedge clk`), and can describe complex timing sequences spanning multiple cycles.

2. **In the syntax `@(posedge clk) req |=> ack`, what does the `|=>` operator mean?**
   - It is the **non-overlapping implication** operator. It means: "If `req` is true on the current clock edge, then evaluate if `ack` is true starting on the *next* clock edge."

3. **What is the difference between `|->` and `|=>`?**
   - `|->` (Overlapping): The consequent (right side) is evaluated on the *same* clock edge as a successful antecedent (left side).
   - `|=>` (Non-overlapping): The consequent is evaluated starting on the *next* clock edge after a successful antecedent. (`A |=> B` is equivalent to `A |-> ##1 B`).

4. **What is a `covergroup` and where is it typically defined and instantiated?**
   - A `covergroup` is a construct that encapsulates the definition of a coverage model (coverpoints, bins, crosses). It is typically defined inside a `class` (like a subscriber or monitor) and must be explicitly instantiated using `new()` inside the class constructor.

5. **What is the purpose of `bins` within a `coverpoint`?**
   - Bins define specific values, sets of values, or transitions that you want to track for a given variable. They group the possible values of a variable into meaningful buckets for coverage analysis.

6. **Explain the concept of `cross` coverage. Give an example of why it is useful.**
   - Cross coverage tracks the occurrence of combinations of two or more coverpoints occurring simultaneously.
   - **Example:** In AXI, you might have a coverpoint for `transaction_type` (Read/Write) and another for `response_type` (OKAY/ERROR). Crossing them ensures you have tested (Read + OKAY), (Read + ERROR), (Write + OKAY), and (Write + ERROR), rather than just testing Reads/Writes independently from Errors.
