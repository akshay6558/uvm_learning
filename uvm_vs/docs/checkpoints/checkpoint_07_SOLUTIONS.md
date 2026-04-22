# Checkpoint 07 Solutions: SystemVerilog Foundations

## Answers

1. **What is the difference between a class, an object, and a handle?**
   > A **class** is the code blueprint/definition. An **object** is the actual allocated memory instance of that class. A **handle** is the pointer/variable used to access that object in memory.

2. **In SystemVerilog arrays, when would you choose an associative array over a dynamic array?**
   > Use an associative array when you have a sparse memory space (e.g., modeling a large memory where you only write to a few scattered addresses). A dynamic array requires contiguous memory allocation, which would waste RAM.

3. **Explain what a `virtual` function does in the context of inheritance.**
   > It enables polymorphism. When a base class handle points to a derived class object, calling a virtual method ensures that the derived class's implementation is executed, rather than the base class's version.

4. **What is the difference between shallow copy and deep copy?**
   > A shallow copy copies the class properties, but if a property is a handle to another object, only the handle is copied (both point to the same nested object). A deep copy creates new instances for all nested objects and copies their values.

5. **Why do we use Cross Coverage in functional coverage?**
   > To ensure combinations of events happen together. Covering that 'req' toggles and 'addr' reaches limits is not enough; cross coverage ensures that 'req' toggled *specifically while* 'addr' was at its limits.
