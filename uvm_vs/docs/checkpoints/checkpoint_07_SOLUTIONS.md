# Checkpoint 07: SystemVerilog Basics (Phase 0) - SOLUTIONS

**Q1: What is the primary difference between a `class` and an `object`?**
**Answer:** A `class` is a blueprint or template that defines properties (variables) and behaviors (methods). An `object` is a specific instance of that class created in memory using the `new()` constructor.

**Q2: What keyword must be used in a base class method to allow a derived class to override it dynamically at runtime?**
**Answer:** The `virtual` keyword. This enables polymorphism, allowing the correct method to be resolved at runtime based on the actual object type, rather than the handle type.

**Q3: Explain the difference between `new` and `new[]`. When would you use each?**
**Answer:** `new()` is the constructor used to allocate memory and initialize an object of a class. `new[]` is used to allocate memory for a dynamic array, specifying its size at runtime.

**Q4: You have an associative array defined as `int my_map[string];`. Write the code to check if the key "AXI" exists in this array.**
**Answer:**
```systemverilog
if (my_map.exists("AXI")) begin
  // Do something
end
```

**Q5: Why is deep copying important when dealing with nested objects (objects that contain handles to other objects)?**
**Answer:** A shallow copy only copies top-level properties and handles. If the original object contains a handle to a nested object, the copied object will point to the *exact same* nested object in memory. Modifying the nested object via the copy will affect the original. A deep copy recursively duplicates all nested objects, ensuring complete independence.

**Q6: What is the main difference between an Immediate Assertion and a Concurrent Assertion?**
**Answer:** Immediate assertions execute sequentially like standard code (e.g., inside an `always_comb` block) and evaluate instantaneously. Concurrent assertions evaluate continuously over time based on clock cycles, making them suitable for checking temporal behaviors and sequences of events.
