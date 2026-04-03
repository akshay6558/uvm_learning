# Checkpoint 07 Solutions: SystemVerilog Basics & UVM Foundations

## Part 1: OOP & Data Structures

**Q1:** What is the primary difference between a class and an object?
**Solution:** A class is a blueprint or template defining properties (variables) and methods (functions/tasks). An object is a specific, instantiated realization of that class in memory (created using `new()`).

**Q2:** If `parent_class` defines a `virtual function void print()`, and `child_class extends parent_class` overrides it, which `print()` function is called in the following scenario?
```systemverilog
parent_class p;
child_class c;
c = new();
p = c;
p.print();
```
**Solution:** The `child_class`'s `print()` function is called. Because the function is marked `virtual`, SystemVerilog uses dynamic binding (polymorphism). It looks at the actual object type in memory (which is a `child_class`), not the handle type (`parent_class`).

**Q3:** Which SystemVerilog data structure is best suited for modeling a sparse memory map (e.g., memory that spans a 32-bit address space but only a few random addresses are actually written to)? Why?
**Solution:** An **associative array** (e.g., `bit [7:0] mem[int unsigned];`). It is best because it only allocates memory for entries that are actually written to, avoiding the massive memory overhead of trying to statically declare an array of $2^{32}$ elements.

## Part 2: Copy & Clone

**Q4:** In SystemVerilog, if you execute `handle_b = new handle_a;`, does `handle_b` receive a shallow copy or a deep copy of `handle_a`? Explain the implication if `handle_a` contains a nested class object.
**Solution:** It receives a **shallow copy**. The implication is that any nested class objects are NOT duplicated; instead, their handles are copied. Both `handle_a` and `handle_b` will now point to the exact same nested object in memory. Changing the nested object via `handle_b` will also affect `handle_a`.

**Q5:** Why is the `clone()` methodology commonly used in UVM when passing sequence items from a Monitor to a Scoreboard? What would happen if you just passed the handle?
**Solution:** Monitors usually reuse the same transaction object handle in a loop, updating its fields for every new bus transaction. If the Monitor just passes the handle to the Scoreboard, by the time the Scoreboard processes it, the Monitor might have overwritten the data with the *next* transaction. Cloning creates an independent deep copy of the transaction at that specific moment in time for the Scoreboard to keep safely.

## Part 3: Assertions & Coverage

**Q6:** What is the difference between the overlapping implication operator `|->` and the non-overlapping implication operator `|=>` in concurrent assertions?
**Solution:**
- Overlapping (`|->`): If the antecedent (left side) is true, evaluation of the consequent (right side) begins on the **same** clock cycle.
- Non-overlapping (`|=>`): If the antecedent is true, evaluation of the consequent begins on the **next** clock cycle. `A |=> B` is equivalent to `A |-> ##1 B`.

**Q7:** Write a simple concurrent property that checks the following: "If signal `start` is high, signal `done` must go high exactly 5 clock cycles later."
**Solution:**
```systemverilog
property p_start_done;
  @(posedge clk) start |-> ##5 done;
endproperty
```

**Q8:** What is the difference between a `coverpoint` and a `covergroup` in SystemVerilog functional coverage?
**Solution:** A `covergroup` is the overall container or block that encapsulates the coverage model and defines when it should be sampled (e.g., `@(posedge clk)`). A `coverpoint` is defined *inside* a covergroup and specifies a specific variable or expression (and its bins) that you want to track coverage for.