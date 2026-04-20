# Checkpoint 07: SystemVerilog Foundations - SOLUTIONS

## Objective
Assess your understanding of advanced SystemVerilog concepts critical for UVM testbench development.

## Questions

### Q1: OOP Polymorphism
Explain what happens in the following code block. What method is executed, and why?

```systemverilog
class Base;
  virtual function void print(); $display("Base"); endfunction
endclass

class Derived extends Base;
  function void print(); $display("Derived"); endfunction
endclass

Base b;
Derived d;
initial begin
  d = new();
  b = d;
  b.print();
end
```

**Solution:**
The string `"Derived"` is printed. This demonstrates **polymorphism**. Because the `print()` function is declared as `virtual` in the Base class, SystemVerilog looks at the actual *object type* being pointed to in memory, not the type of the *handle* used to access it. Even though `b` is a Base class handle, it points to a `Derived` class object, so `Derived::print()` is called.

---

### Q2: Data Structures
You need to model a large, sparse memory where only a few addresses will actually be read or written during a test. Which SystemVerilog data structure is most appropriate, and why?

**Solution:**
An **associative array** is the most appropriate data structure (e.g., `logic [31:0] memory [int];`). Associative arrays allocate memory only when a specific key (address) is written to. This is perfectly suited for sparse memory models where allocating a contiguous block of memory (like a dynamic array) would consume excessive RAM and likely cause the simulation to crash.

---

### Q3: Copy vs Clone
Why is it dangerous to simply assign one object handle to another (`obj_A = obj_B;`) when trying to create a copy of a transaction to send to a scoreboard? Explain the difference between this and a "deep copy".

**Solution:**
Assigning `obj_A = obj_B` does not create a copy of the object; it only copies the pointer. Both handles now point to the exact same object in memory. If the driver modifies `obj_B` (e.g., clears it for the next transaction), those changes are instantly reflected in `obj_A`, corrupting the data the scoreboard is trying to check.

A **deep copy** creates a completely new, independent object in memory and recursively copies all data, including any nested sub-objects. Modifying the original object will not affect the deep copy.

---

### Q4: Assertions and Coverage
What is the difference between an immediate assertion and a concurrent assertion? Provide a brief example of where you would use each.

**Solution:**
*   **Immediate Assertion:** Evaluated instantly like an `if` statement. It does not span across clock cycles.
    *   *Usage:* Checking internal state within a function or procedural block. E.g., `assert(ptr != null)` before dereferencing a pointer.
*   **Concurrent Assertion:** Evaluated over time, synchronized to a clock edge. Uses properties to define temporal sequences.
    *   *Usage:* Checking protocol timing rules across multiple cycles. E.g., `assert property (@(posedge clk) req |=> ##[1:5] ack)` to ensure an acknowledge signal follows a request within 1 to 5 cycles.
