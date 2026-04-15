# Checkpoint 07: SystemVerilog Foundation

## Instructions
Answer the following questions to verify your understanding of SystemVerilog OOP, data structures, assertions, and coverage before moving on to UVM components.

### Questions

**Q1: Polymorphism**
What is required in a base class for a derived class to successfully override a method and have it called via a base class handle?

**Q2: Dynamic vs Associative Arrays**
If you need to model a 4GB memory space where only 5-10 addresses will be written to during a test, which data structure should you use and why?

**Q3: Shallow vs Deep Copy**
If `Object A` has a handle to `Object B`, and you perform a shallow copy of `Object A` to create `Object C`, what happens if you modify a property inside `Object B` through `Object C`?

**Q4: Assertion Operators**
What is the difference between the overlapped implication operator (`|->`) and the non-overlapped implication operator (`|=>`)?

**Q5: Coverage Sampling**
Why do we typically sample covergroups on a clock edge (`@(posedge clk)`) rather than whenever a variable changes?
