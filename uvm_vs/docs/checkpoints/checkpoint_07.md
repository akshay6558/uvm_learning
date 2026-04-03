# Checkpoint 07: SystemVerilog Basics & UVM Foundations

Answer the following questions to test your understanding of Phase 3 concepts.

## Part 1: OOP & Data Structures

**Q1:** What is the primary difference between a class and an object?
**Your Answer:**


**Q2:** If `parent_class` defines a `virtual function void print()`, and `child_class extends parent_class` overrides it, which `print()` function is called in the following scenario?
```systemverilog
parent_class p;
child_class c;
c = new();
p = c;
p.print();
```
**Your Answer:**


**Q3:** Which SystemVerilog data structure is best suited for modeling a sparse memory map (e.g., memory that spans a 32-bit address space but only a few random addresses are actually written to)? Why?
**Your Answer:**



## Part 2: Copy & Clone

**Q4:** In SystemVerilog, if you execute `handle_b = new handle_a;`, does `handle_b` receive a shallow copy or a deep copy of `handle_a`? Explain the implication if `handle_a` contains a nested class object.
**Your Answer:**


**Q5:** Why is the `clone()` methodology commonly used in UVM when passing sequence items from a Monitor to a Scoreboard? What would happen if you just passed the handle?
**Your Answer:**



## Part 3: Assertions & Coverage

**Q6:** What is the difference between the overlapping implication operator `|->` and the non-overlapping implication operator `|=>` in concurrent assertions?
**Your Answer:**


**Q7:** Write a simple concurrent property that checks the following: "If signal `start` is high, signal `done` must go high exactly 5 clock cycles later."
**Your Answer:**
```systemverilog
// Write property here
```

**Q8:** What is the difference between a `coverpoint` and a `covergroup` in SystemVerilog functional coverage?
**Your Answer:**
