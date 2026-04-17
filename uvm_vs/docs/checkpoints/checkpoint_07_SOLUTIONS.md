# Checkpoint 07 Solutions: SystemVerilog OOP, Data Structures, and Copy/Clone

## Answers

1. **What is the difference between a `class` and an `object` in SystemVerilog?**
   - A **class** is a blueprint or template that defines properties (variables) and methods (behaviors). An **object** is a specific instance of that class created in memory using the `new()` constructor.

2. **Why is the `virtual` keyword important when declaring class methods?**
   - The `virtual` keyword enables **polymorphism**. It tells the compiler to look at the actual object type at runtime (rather than the handle type) to determine which version of the method to execute, allowing a derived class to override a base class method.

3. **What is the primary advantage of using a queue over a standard dynamic array?**
   - Queues provide built-in methods optimized for adding/removing elements from the front or back (`push_front`, `push_back`, `pop_front`, `pop_back`), making them ideal for implementing FIFOs and transaction pipelines without manually resizing the array.

4. **When would you choose to use an associative array instead of a queue?**
   - Associative arrays are ideal when the index space is sparse, non-contiguous, or non-integer (e.g., using a `string` as a key). They are heavily used for modeling large memory spaces where allocating an array for every possible address would consume too much memory.

5. **Explain the difference between a shallow copy and a deep copy. Why is deep copy essential in UVM?**
   - **Shallow Copy:** Creates a new object and copies primitives, but if the object contains handles to other objects, only the handles are copied (both objects point to the same nested objects).
   - **Deep Copy:** Creates a new object and recursively creates new copies of all nested objects so they are completely independent.
   - **Why essential:** If you use a shallow copy to pass a transaction from a generator to a driver, modifying the transaction in the generator for the next cycle would accidentally overwrite the data currently being processed by the driver.

6. **In UVM, what is the standard method used to perform a deep copy?**
   - The `clone()` method. It internally creates a new object instance and then calls `copy()` to duplicate all the data into the new instance.
