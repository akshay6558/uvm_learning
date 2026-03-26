# Checkpoint 08 Solutions: Assertions & Coverage

## Solutions:

1. **What is the difference between an Immediate Assertion and a Concurrent Assertion?**
   - **Answer:** An immediate assertion is placed in procedural blocks (like `always_comb` or `initial`) and checked continuously as the code executes. A concurrent assertion is temporal (based on clocks and events), placed outside of procedural blocks or tied to an interface, checking sequences of events over multiple clock cycles.

2. **In the expression `req |=> ##[1:3] ack;`, what does `|=>` mean?**
   - **Answer:** It means "non-overlapping implication." If `req` is true at the current clock cycle, check that `ack` is true within 1 to 3 clock cycles *starting from the NEXT clock cycle*.

3. **In the expression `req |-> ##[1:3] ack;`, what does `|->` mean?**
   - **Answer:** It means "overlapping implication." If `req` is true at the current clock cycle, check that `ack` is true within 1 to 3 clock cycles *starting from the SAME clock cycle*.

4. **What is a `covergroup` and what does it measure?**
   - **Answer:** A `covergroup` is a structure that contains one or more `coverpoints` and bins. It defines the metrics for functional coverage and measures the completeness of your tests against the verification plan. You must instantiate it and sample the data at specific events (like `posedge clk`).

5. **Why would you use cross coverage?**
   - **Answer:** Cross coverage is used to measure the intersection of multiple variables simultaneously (e.g., verifying that you have seen *reads* to *every possible address range*, not just reads in general and addresses in general).
