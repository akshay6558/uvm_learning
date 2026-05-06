# Checkpoint 00: SystemVerilog Foundations

Test your knowledge of the SystemVerilog basics before moving to UVM!

## Q1: OOP Polymorphism
Explain what happens if a method is *not* declared `virtual` in a base class, but is overridden in a derived class, and you call it using a base class handle pointing to a derived object.

*Your Answer:*


## Q2: Data Structures
Which SystemVerilog data structure is best suited for an associative memory map with sparse, random 32-bit addresses?
A) Queue
B) Dynamic Array
C) Associative Array

*Your Answer:*


## Q3: Copy vs Clone
Why does UVM require deep copying (custom `copy()` / `clone()` functions) for transactions (`uvm_sequence_item`) instead of just using the SystemVerilog `new` operator for shallow copying?

*Your Answer:*


## Q4: Assertions
Write a concurrent assertion property that checks: If `frame` goes high, `data_valid` must stay high for exactly 4 consecutive clock cycles.

*Your Answer:*
