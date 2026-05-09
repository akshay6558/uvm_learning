# Checkpoint 8: Solutions

1. **What happens when you do `Packet p2 = p1;` in SystemVerilog?**
   - **Answer:** `p2` now points to the exact same object as `p1`.

2. **Explain the difference between a shallow copy (`new p1`) and a deep copy.**
   - **Answer:** A shallow copy creates a new object and copies all top-level properties. However, if any property is a handle to another object, only the handle is copied (both the original and the copy will point to the same nested object). A deep copy creates a new top-level object AND recursively creates new instances of any nested objects, copying their values as well.

3. **In the UVM context, what two steps does a typical `clone()` method perform?**
   - **Answer:** 1) It allocates a new object using `new()`. 2) It calls the `copy()` method to copy the properties of `this` into the newly allocated object, then returns the handle to the new object.
