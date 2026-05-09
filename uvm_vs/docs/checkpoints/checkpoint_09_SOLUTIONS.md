# Checkpoint 9: Solutions

1. **What is the primary difference between an Immediate Assertion and a Concurrent Assertion?**
   - **Answer:** An immediate assertion is evaluated immediately like a procedural statement (e.g., inside an `initial` or `always` block), checking a condition at a single point in time. A concurrent assertion is evaluated over multiple clock cycles and is tied to a specific clock edge.

2. **In the context of coverage, what is a `covergroup`?**
   - **Answer:** A `covergroup` is a construct that encapsulates coverage specifications. It contains `coverpoints` (variables to sample) and defines when the sampling should occur (e.g., `@(posedge clk)`).

3. **What does `cross` coverage measure?**
   - **Answer:** Cross coverage measures the simultaneous occurrence of values from two or more coverpoints. For example, it tracks if a specific `address` range was accessed during a specific `opcode` operation.
