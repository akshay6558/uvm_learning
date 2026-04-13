# Checkpoint 00: SystemVerilog Fundamentals - SOLUTIONS

## Answers

1. **What is the difference between a shallow copy and a deep copy in SystemVerilog?**
   - **Answer:** A shallow copy (created using `new`) only copies top-level properties. If the object contains handles to other sub-objects, only the handles are copied, meaning both the original and the copy point to the *same* sub-objects. A deep copy recursively duplicates the main object and all its sub-objects, creating a completely independent copy.

2. **If you assign a derived class object to a base class handle, which `display()` method will be called if `display()` is declared as `virtual` in the base class?**
   - **Answer:** Because the method is `virtual`, SystemVerilog uses polymorphism and looks at the actual object type in memory. It will call the derived class's `display()` method.

3. **What is the main advantage of using an associative array over a standard array or dynamic array?**
   - **Answer:** Associative arrays allow indexing by any data type (like strings or large bit vectors) and only allocate memory when an entry is written. This makes them ideal for modeling sparse memory spaces (like a 4GB address space where only a few addresses are used).

4. **Write a simple concurrent assertion that checks: If signal `START` is high on a clock edge, signal `DONE` must go high exactly 5 clock cycles later.**
   - **Answer:**
   ```systemverilog
   property p_start_done;
     @(posedge clk) START |-> ##5 DONE;
   endproperty
   assert property(p_start_done);
   ```
