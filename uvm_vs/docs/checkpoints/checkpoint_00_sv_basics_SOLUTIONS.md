# Phase 0 Checkpoint: SystemVerilog Basics - SOLUTIONS

## Q1: OOP and Polymorphism
You have a base class handle pointing to an extended class object. You call a method on that handle.
How does the `virtual` keyword change which method gets executed?

**Solution:**
If the method is **not virtual**, the compiler looks at the *type of the handle* (the base class) and executes the base class method.
If the method **is virtual**, the compiler looks at the *type of the object the handle points to* (the extended class) and executes the extended class method. This is polymorphism.

## Q2: Data Structures
If you need to model a 4GB memory space where only a few addresses will actually be written to during a test, which SystemVerilog data structure should you use, and why?

**Solution:**
You should use an **Associative Array**. A standard dynamic or fixed array of that size would require allocating 4GB of RAM in your simulator, crashing it. An associative array only allocates memory when an entry is actually written, perfectly modeling a sparse memory space.

## Q3: Copy vs Clone
Explain the difference between a shallow copy (`new`) and a deep copy. Why is a shallow copy dangerous when dealing with nested objects in UVM?

**Solution:**
A shallow copy copies object properties by value, but copies object handles by reference. A deep copy recursively creates new instances of all inner objects.
Shallow copies are dangerous because if you shallow copy a transaction with a nested `header` object, both transactions will point to the *same* header object in memory. Modifying the header in one transaction will silently corrupt the other transaction!

## Q4: Assertions
Write a simple concurrent assertion property that checks: "When `valid` is high, `ready` must be high within 5 clock cycles."

**Solution:**
```systemverilog
property valid_ready_prop;
  @(posedge clk) valid |-> ##[0:5] ready;
  // Note: [1:5] is also acceptable depending on if you want to allow
  // the handshake on the same cycle valid goes high.
endproperty
```
