# Checkpoint 07 Solutions: SystemVerilog OOP & Data Structures

## Part 1: OOP Concepts

**Q1: What is the primary difference between a class and an object?**
> **Solution:** A class is a template or blueprint that defines the properties (data variables) and methods (functions/tasks). An object is an instance of that class created in memory using the `new()` function.

**Q2: Explain the purpose of the `virtual` keyword when defining a method in a parent class.**
> **Solution:** The `virtual` keyword enables polymorphism. When a method is declared as `virtual` in a parent class, it allows a child class to override that method. Crucially, when a parent class handle points to a child class object, calling the `virtual` method will execute the child class's version of the method, rather than the parent's.

**Q3: If you have a parent class handle pointing to a child class object, and you call a non-virtual method that exists in both classes, which method gets executed (parent's or child's)?**
> **Solution:** The parent class's method gets executed. Without the `virtual` keyword, the system uses the type of the handle (parent), not the type of the underlying object (child), to determine which method to call.

## Part 2: Data Structures

**Q4: When would you choose to use a dynamic array instead of a queue?**
> **Solution:** Dynamic arrays are preferred when you need an array whose size can be determined or changed at runtime but whose overall structure is meant to be mostly contiguous and accessed via integer indices (e.g., buffering a block of data where the total size is known but not at compile time). Queues are preferred when you need to frequently add or remove elements, particularly from the front or back (e.g., FIFOs, transaction lists).

**Q5: What is the main advantage of an associative array over a dynamic array when modeling a large memory space (e.g., a 32-bit address space)?**
> **Solution:** Associative arrays are sparse. If you model a 32-bit memory space with a dynamic array, you must allocate memory for every single address, which would consume an enormous amount of RAM (gigabytes). An associative array only allocates memory for the specific addresses (keys) that are actually accessed or written to.

**Q6: What will be the final contents of the queue `q` after the following operations?**
```systemverilog
int q[$] = {10, 20};
q.push_front(5);
q.push_back(30);
q.pop_back();
```
> **Solution:** The final contents will be `{5, 10, 20}`.
> *   Start: `{10, 20}`
> *   `push_front(5)`: `{5, 10, 20}`
> *   `push_back(30)`: `{5, 10, 20, 30}`
> *   `pop_back()`: Removes `30`. Result: `{5, 10, 20}`.