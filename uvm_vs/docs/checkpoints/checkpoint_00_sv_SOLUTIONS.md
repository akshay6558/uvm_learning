# Checkpoint 0: SystemVerilog Foundation - SOLUTIONS

## 1. Object-Oriented Programming
**Q1.1:** What is the difference between a class and an object?
**Solution:** A class is a blueprint or template that defines properties and methods. An object is a specific instance of that class created in memory during runtime using the `new()` constructor.

**Q1.2:** Explain the concept of polymorphism and what keyword is required in SystemVerilog to enable it for class methods.
**Solution:** Polymorphism allows a base class handle to refer to a derived class object. When a method is called via that base class handle, the system dynamically determines at runtime to execute the derived class's overridden version of that method. The `virtual` keyword is required on the method in the base class to enable this behavior.

## 2. Data Structures
**Q2.1:** You are building a scoreboard that needs to store outstanding transactions until they are matched. Order matters. Which data structure should you use, and why?
**Solution:** A **Queue**. Queues allow easy pushing and popping from the front or back (`push_back`, `pop_front`), naturally modeling FIFO behavior which is perfect for ordered transaction matching.

**Q2.2:** You are verifying a 4GB memory model. You only expect the test to write to a few hundred random addresses. Which data structure should you use to model this memory, and why?
**Solution:** An **Associative Array**. A static or dynamic array would try to allocate 4GB of memory in the simulator, causing a crash. An associative array uses sparse allocation, only using memory for the specific addresses that are actually written to.

## 3. Copy and Clone
**Q3.1:** What is the primary danger of using a shallow copy (e.g., `packet p2 = new p1;`) when `p1` contains another class object inside it?
**Solution:** A shallow copy only copies the *handle* of nested objects. Both `p1` and `p2` will end up pointing to the exact same nested object in memory. Modifying the nested object through `p2` will unintentionally modify `p1`'s data. A deep copy is required to instantiate completely new nested objects.

**Q3.2:** What is the difference between `copy()` and `clone()` methods?
**Solution:** `copy()` is a method called on an *already existing* object to overwrite its properties with values from another object (e.g., `p2.copy(p1)`). `clone()` creates a completely *new* object, performs a deep copy into it, and returns the handle to the newly created object (e.g., `p2 = p1.clone()`).

## 4. Assertions (SVA)
**Q4.1:** What is the difference between the overlapping implication operator (`|->`) and the non-overlapping implication operator (`|=>`)?
**Solution:**
- `|->` (Overlapping): Evaluates the consequent on the **same** clock cycle that the antecedent succeeds.
- `|=>` (Non-overlapping): Evaluates the consequent on the **next** clock cycle after the antecedent succeeds.

**Q4.2:** Write a concurrent assertion property that verifies: "If signal `A` is asserted, signal `B` must be asserted exactly 2 clock cycles later."
**Solution:**
```systemverilog
property p_a_to_b;
  @(posedge clk) A |-> ##2 B;
endproperty
```

## 5. Functional Coverage
**Q5.1:** Why do we need functional coverage when we already have code coverage tools checking if every line of RTL was executed?
**Solution:** Code coverage only proves that the code ran, not that it did what the specification required. Functional coverage proves that specific *features, scenarios, and corner cases* defined in the verification plan actually occurred during simulation.

**Q5.2:** What is a `cross` coverage point? Give an example scenario where it would be useful.
**Solution:** Cross coverage tracks the combination of two or more independent coverpoints occurring simultaneously.
**Example:** Coverpoint A tracks address alignment (Aligned, Unaligned). Coverpoint B tracks transaction type (Read, Write). Crossing them ensures we tested all four combinations: Aligned-Read, Unaligned-Read, Aligned-Write, Unaligned-Write.