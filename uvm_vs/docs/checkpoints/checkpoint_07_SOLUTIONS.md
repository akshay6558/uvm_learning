# Checkpoint 07: SystemVerilog OOP & Data Structures - SOLUTIONS

## Questions & Solutions

**Q1: What is the primary difference between a shallow copy and a deep copy in SystemVerilog? Provide a scenario where a shallow copy would cause a bug.**

**Solution:**
A shallow copy only copies the memory footprint of the top-level object. Any internal object handles are copied as pointers, meaning both the original and copied object point to the same internal object. A deep copy (implemented manually via a custom `copy()` method) creates brand new copies of all nested objects as well.
*Bug scenario:* If you shallow copy a packet object that contains a handle to a payload array, modifying the payload in the copied packet will unintentionally modify the payload in the original packet.

---

**Q2: In SystemVerilog polymorphism, if a base class handle points to a derived class object, and you call a method that is NOT marked as `virtual`, which class's method executes?**

**Solution:**
The *base class's* method executes. The method is resolved based on the type of the handle, not the type of the underlying object, unless the method is marked `virtual`.

---

**Q3: Which data structure would be most appropriate for modeling a sparse 4GB memory map in a testbench, and why?**

**Solution:**
An *Associative Array*. Allocating a 4GB dynamic array would consume massive amounts of host memory and likely crash the simulator. Associative arrays only allocate memory for indices that are actually written to, making them perfect for sparse memory maps.

---

**Q4: Given the queue `int q[$] = '{1, 2, 3};`, write the exact SystemVerilog statement to insert the value `99` between `1` and `2`.**

**Solution:**
`q.insert(1, 99);`
(The first argument is the index where the new item will be placed. Placing it at index 1 shifts the existing '2' and '3' to the right).
