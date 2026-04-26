# Checkpoint 07 Solutions: SystemVerilog Foundations

## OOP & Data Structures

**Q1: What is the difference between a class and an object?**

**Solution:** A class is a blueprint or template that defines properties (variables) and methods (functions/tasks). An object is an actual instance of that class created in memory using the `new()` constructor.

**Q2: What keyword is used to implement inheritance in SystemVerilog?**

**Solution:** `extends`. For example: `class Child extends Parent;`

**Q3: Explain the concept of polymorphism and what keyword is required for it to work.**

**Solution:** Polymorphism allows a base class handle to point to a derived class object, and when a method is called via the base handle, the derived class's overridden method is executed instead of the base class's method. It requires the `virtual` keyword on the method in the base class.

**Q4: Which data structure would you choose for a scoreboard that needs to store transactions and pop them in the order they were received?**

**Solution:** A Queue (`[$]`). It supports FIFO (First-In-First-Out) operations easily with `push_back()` and `pop_front()`.

**Q5: Which data structure would you choose to model a sparse memory where you only want to allocate memory for addresses that are actually written to?**

**Solution:** An Associative Array (`[index_type]`). It dynamically allocates memory only when a specific index (like an address) is accessed/written.

## Copying and Cloning

**Q6: What is the difference between handle assignment (`p2 = p1;`) and shallow copy (`p2 = new p1;`)?**

**Solution:** Handle assignment just makes `p2` point to the exact same object in memory as `p1`; no new object is created. A shallow copy creates a brand new object for `p2` and copies the top-level properties from `p1` into it.

**Q7: In a shallow copy, what happens to handles of nested objects?**

**Solution:** The handles are copied, but the nested objects themselves are not duplicated. Both the original object and the new shallow-copied object will point to the exact same nested objects in memory.

**Q8: Why is cloning useful when you have a base class handle pointing to a derived class object?**

**Solution:** Cloning allows you to create an exact copy of the object, including its true derived type, without needing to know its exact type at compile time. It uses polymorphism (a virtual `clone` method) to ensure the correct derived class is allocated and copied, returning a base class handle to the new copy.