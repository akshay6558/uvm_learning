# Phase 3 Checkpoint 07 Solutions: SystemVerilog Basics & OOP

## Solutions

---

### Question 1: Classes vs. Objects
Explain the difference between a class and an object in SystemVerilog. Why do we need the `new()` function?

**Solution:**
A class is a static blueprint or template defining the structure (variables) and behavior (methods) of an entity. An object is a dynamic, concrete instance of a class created in memory during runtime.
The `new()` function is the constructor; it is required to allocate physical memory space for the object and initialize its variables. Without calling `new()`, a class handle is simply a `null` pointer.

---

### Question 2: Polymorphism
You have a base class `Transaction` with a function `display()`. A child class `ReadTransaction` overrides `display()`.
If you assign a `ReadTransaction` object to a `Transaction` handle, which `display()` method gets called when you invoke it via the handle? What specific keyword must be present in the base class for this to happen?

**Solution:**
The `ReadTransaction` child class's `display()` method gets called.
This behavior is called Polymorphism. For it to work correctly, the `display()` function in the base class (`Transaction`) must be declared with the `virtual` keyword. This tells the simulator to resolve the method call dynamically based on the actual object type, not the handle type.

---

### Question 3: Copy vs. Clone
In UVM, why is a "Deep Copy" (clone) generally preferred over a "Shallow Copy" when duplicating sequence items (transactions)? What issue might arise if you use a shallow copy?

**Solution:**
Deep Copy (clone) is preferred because it recursively copies all nested objects, creating completely independent replicas.
If a shallow copy is used on a transaction containing handles to other objects (e.g., an array of data packets), both the original and the copied transaction will share handles pointing to the exact same nested objects in memory. Modifying nested data in the copy will unintentionally alter the original transaction, leading to unpredictable testbench bugs.

---

### Question 4: Data Structures Comparison
When would you choose to use an Associative Array over a Dynamic Array? Provide a specific hardware verification scenario where an Associative Array is clearly the better choice.

**Solution:**
An Associative Array is chosen over a Dynamic Array when the index space is extremely large, sparse, or non-integer (like strings). Memory is only allocated when elements are written, making it highly efficient for sparse data sets.
**Scenario:** Modeling a 4GB memory space (e.g., a DDR controller verification). A dynamic array would attempt to allocate 4 billion elements upfront, likely crashing the simulator out of memory. An associative array `byte mem[int]` will only consume memory for the specific addresses written during the test.

---

### Question 5: Queue Operations
Given a queue of bytes initialized as `byte q[$] = '{8'h11, 8'h22, 8'h33};`:
What are the exact values in the queue (in order) after executing the following operations?
```systemverilog
q.push_back(8'h44);
q.pop_front();
q.insert(1, 8'hAA);
```

**Solution:**
1. Initial: `{8'h11, 8'h22, 8'h33}`
2. After `q.push_back(8'h44)`: `{8'h11, 8'h22, 8'h33, 8'h44}`
3. After `q.pop_front()`: `{8'h22, 8'h33, 8'h44}` (removes the first element, 8'h11)
4. After `q.insert(1, 8'hAA)`: `{8'h22, 8'hAA, 8'h33, 8'h44}` (inserts 8'hAA at index 1, shifting subsequent elements)