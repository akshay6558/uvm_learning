# Phase 0 Checkpoint: SystemVerilog Foundation

## Instructions
Answer the following questions to test your understanding of the foundational SystemVerilog concepts. Compare your answers with `checkpoint_00_SOLUTIONS.md`.

### Question 1: OOP Handles
What is the difference between an object and a handle in SystemVerilog? What happens when you assign one handle to another (e.g., `handle2 = handle1`)?

### Question 2: Polymorphism
You have a base class `Animal` with a virtual method `make_sound()`, and an extended class `Dog` that overrides `make_sound()`. If you assign a `Dog` object to an `Animal` handle and call `make_sound()`, whose method is executed and why?

### Question 3: Queues vs Dynamic Arrays
When would you choose to use a Queue (`[$]`) instead of a Dynamic Array (`[]`) in a UVM testbench?

### Question 4: Copying Objects
Why is a shallow copy dangerous when an object contains handles to other objects? What is the solution?

### Question 5: Coverage
What is the difference between a `covergroup` and an `assert property` block? Explain the role of each in the verification loop.
