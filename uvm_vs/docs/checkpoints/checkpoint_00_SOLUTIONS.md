# Checkpoint 00 SOLUTIONS: SystemVerilog Fundamentals

**Instructions:** Answer the following questions based on the SV fundamentals phase.

1. What is the difference between a shallow copy (`new old_obj`) and a deep copy in SystemVerilog?
   - [ ] A) Shallow copy creates completely independent duplicates, deep copy shares handles.
   - [x] B) Shallow copy duplicates primary properties but nested object handles still point to the original objects; deep copy creates new instances of nested objects as well.
   - [ ] C) There is no difference, both duplicate everything.

2. In polymorphism, if a virtual method is called via a base class handle that points to an extended class object, which method executes?
   - [ ] A) The base class method.
   - [x] B) The extended class method.
   - [ ] C) Both methods execute sequentially.

3. Explain briefly why `clone()` is implemented as a virtual method in UVM-like architectures instead of just using standard `copy()`.
   **Answer:** `clone()` allocates the new object and then calls `copy()`. Since allocation requires knowing the exact class type, making `clone()` virtual allows a base class handle pointing to an extended object to correctly allocate an extended object dynamically.

4. When writing a concurrent assertion (SVA), what does the `|->` (overlapping implication) operator signify?
   **Answer:** If the antecedent (left side) evaluates to true, the consequent (right side) is checked at the *same* clock cycle.
