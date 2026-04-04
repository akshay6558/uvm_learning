# Checkpoint 7 Solutions: SV OOP and Data Structures

## Question 1: Handles vs. Objects
**What is the difference between a handle and an object in SystemVerilog? What happens when you do `handleB = handleA`?**

**Answer:**
An object is an actual instance of a class allocated in memory (created via `new()`). A handle is a variable that points to that memory location.
When you do `handleB = handleA`, you are copying the pointer, not the object. Both handles now point to the exact same object in memory. Modifying the object via `handleB` will reflect when reading from `handleA`.

## Question 2: Polymorphism
**If class `Child` extends class `Base` and both have a method called `display()`, how do you ensure that calling `base_handle.display()` executes the `Child`'s version of the method when `base_handle` points to a `Child` object?**

**Answer:**
The method `display()` must be declared as `virtual` in the `Base` class. This enables polymorphism, allowing the run-time type of the object (Child) to determine which method is called, rather than the compile-time type of the handle (Base).

## Question 3: Data Structures
**Which SystemVerilog data structure is best suited for modeling a 4GB sparse memory map, and why?**

**Answer:**
An **associative array** is best. It does not allocate contiguous memory for the entire 4GB space. Instead, it only allocates memory for the specific addresses (keys) that are written to, making it highly memory-efficient for sparse address spaces.

## Question 4: Deep vs Shallow Copy
**Why might a shallow copy of a transaction object containing a dynamic array payload cause a bug in a UVM testbench?**

**Answer:**
A shallow copy only copies the *handle* to the dynamic array. If you pass the shallow copy down the pipeline and later modify the original transaction's array (e.g., in a sequence loop to generate the next transaction), the downstream component will see the new data, corrupting the testbench state. A deep copy is required to create a separate, independent array for the copied object.
