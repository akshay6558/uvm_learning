# Phase 0 Checkpoint: SystemVerilog Basics

Test your understanding of the foundational SystemVerilog concepts.

## Questions

1.  **OOP:** What is the difference between declaring a class variable (e.g., `transaction tr;`) and calling the `new()` function?
2.  **Data Structures:** If you need to model a 4GB memory space but your test will only ever read/write to 5 specific addresses, which data structure should you use and why?
3.  **Queues:** What are the two main methods used to add data to a queue?
4.  **Copying:** You have a `packet` object `p1` that contains a handle to a `header` object. You perform `p2 = new p1;`. If you modify `p2.header.address`, will `p1.header.address` also change? Why or why not?
5.  **Assertions:** Explain what this assertion checks: `property p1; @(posedge clk) a |-> ##[1:2] b; endproperty`
6.  **Coverage:** What is the difference between a `covergroup` and a `coverpoint`?
