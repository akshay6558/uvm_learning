# Checkpoint 00: SystemVerilog Foundations - SOLUTIONS

## Q1: OOP Polymorphism
Explain what happens if a method is *not* declared `virtual` in a base class, but is overridden in a derived class, and you call it using a base class handle pointing to a derived object.

**Solution:** The base class method will be executed. Without the `virtual` keyword, the method call is resolved at compile time based on the *type of the handle* (which is the base class), not the type of the object it points to.

## Q2: Data Structures
Which SystemVerilog data structure is best suited for an associative memory map with sparse, random 32-bit addresses?
A) Queue
B) Dynamic Array
C) Associative Array

**Solution:** C) Associative Array. It allocates memory only when a new key (address) is added, making it highly efficient for sparse memory spaces.

## Q3: Copy vs Clone
Why does UVM require deep copying (custom `copy()` / `clone()` functions) for transactions (`uvm_sequence_item`) instead of just using the SystemVerilog `new` operator for shallow copying?

**Solution:** Sequence items often contain complex nested objects (like dynamic arrays or other class handles). A shallow copy would leave both the original and the copied transaction pointing to the same nested objects. Modifying the data in the sequencer/driver could unintentionally corrupt the original sequence's data.

## Q4: Assertions
Write a concurrent assertion property that checks: If `frame` goes high, `data_valid` must stay high for exactly 4 consecutive clock cycles.

**Solution:**
```systemverilog
property p_frame_valid;
  @(posedge clk) $rose(frame) |-> data_valid [*4];
endproperty
assert property(p_frame_valid);
```
