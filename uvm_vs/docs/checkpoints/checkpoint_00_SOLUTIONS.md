# Checkpoint 0: SystemVerilog Basics - SOLUTIONS

## Question 1: Data Structures
You need to model a sparse memory system where you only write to a few random addresses across a 32-bit address space. Which SystemVerilog data structure is most appropriate and why?

**Solution:**
An **associative array**. Because the address space is huge (32-bit = 4GB), allocating a dynamic array or queue of that size would run out of memory. Associative arrays (hash maps) only allocate memory for indices that are actually used.

## Question 2: OOP & Polymorphism
What is the purpose of the `virtual` keyword when defining a method in a SystemVerilog class? What happens if you forget it?

**Solution:**
The `virtual` keyword enables polymorphism. It tells the simulator to look at the *object type* rather than the *handle type* when deciding which method to execute. If forgotten, assigning a child object to a parent handle and calling the method will execute the *parent's* method instead of the intended child's overridden method.

## Question 3: Copying
Explain the difference between `Packet p2 = new p1;` and calling a custom `p2.copy(p1)` function (assuming `copy` implements a deep copy).

**Solution:**
`Packet p2 = new p1;` performs a **shallow copy**. It copies basic properties, but if `p1` contains handles to other objects, `p2` gets the same handles. They will both point to the *exact same sub-objects*.
A custom `copy()` function performing a **deep copy** will create brand new instances of all sub-objects, ensuring `p2` is completely independent of `p1`.

## Question 4: Assertions
Write a concurrent assertion property `p_grant` that checks: at the positive edge of `clk`, if `req` is high, `grant` must become high exactly 2 clock cycles later.

**Solution:**
```systemverilog
property p_grant;
  @(posedge clk) req |=> ##1 grant;
  // OR: @(posedge clk) req |-> ##2 grant;
endproperty
```
