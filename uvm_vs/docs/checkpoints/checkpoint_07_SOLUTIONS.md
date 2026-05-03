# Checkpoint 07 Solutions: SystemVerilog OOP & Data Structures

## Answers

**Q1: What is the output of the following code? Why?**
**Answer:** The output is `"Base"`. Because the `print()` function is not declared as `virtual`, polymorphism is not enabled. The compiler looks at the handle type (`Base`), not the object type (`Ext`), and calls the `Base` class's function.

**Q2: What keyword should be added to the `print()` function in Q1 to make it output "Ext"?**
**Answer:** `virtual`. (i.e., `virtual function void print();`). This tells SystemVerilog to dynamically check the actual object type at runtime.

**Q3: Which data structure would you use to store a sparse memory block modeled with a 32-bit address space, and why?**
**Answer:** An associative array (`int memory[int];` or `int memory[bit[31:0]];`). Because an associative array only allocates memory for entries that are actually written to, avoiding the impossible task of allocating 4GB for a dynamic array.

**Q4: If `obj1` contains a handle to `payload_obj`, and you perform `obj2 = new obj1;`, what happens if you modify `obj2.payload_obj.data`? Does it affect `obj1`?**
**Answer:** Yes, it affects `obj1`. The `new` operator performs a shallow copy, meaning the handle to `payload_obj` is copied, but a new `payload_obj` itself is not created. Both `obj1` and `obj2` point to the same shared memory space. A deep copy function is required to avoid this.
