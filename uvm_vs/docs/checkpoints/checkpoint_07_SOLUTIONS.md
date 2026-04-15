# Checkpoint 07 Solutions: SystemVerilog Foundation

**Q1: Polymorphism**
What is required in a base class for a derived class to successfully override a method and have it called via a base class handle?
* **Answer:** The method in the base class must be declared with the `virtual` keyword.

**Q2: Dynamic vs Associative Arrays**
If you need to model a 4GB memory space where only 5-10 addresses will be written to during a test, which data structure should you use and why?
* **Answer:** You should use an **Associative Array**. It allocates memory only when an element is written to, making it highly efficient for sparse memory modeling. A dynamic array would attempt to allocate 4GB of memory contiguously, which would likely crash the simulator.

**Q3: Shallow vs Deep Copy**
If `Object A` has a handle to `Object B`, and you perform a shallow copy of `Object A` to create `Object C`, what happens if you modify a property inside `Object B` through `Object C`?
* **Answer:** The modification will be visible in `Object A` as well. A shallow copy only copies the handle, not the object it points to. Therefore, both `Object A` and `Object C` point to the exact same `Object B` in memory.

**Q4: Assertion Operators**
What is the difference between the overlapped implication operator (`|->`) and the non-overlapped implication operator (`|=>`)?
* **Answer:**
  - `|->` (Overlapped): Evaluates the consequent on the **same** clock cycle that the antecedent succeeds.
  - `|=>` (Non-overlapped): Evaluates the consequent on the **next** clock cycle after the antecedent succeeds.

**Q5: Coverage Sampling**
Why do we typically sample covergroups on a clock edge (`@(posedge clk)`) rather than whenever a variable changes?
* **Answer:** Sampling on a clock edge prevents multiple identical samples during a single cycle due to delta cycle glitches or combinational logic settling. It ensures coverage represents stable, cycle-accurate behavior.
