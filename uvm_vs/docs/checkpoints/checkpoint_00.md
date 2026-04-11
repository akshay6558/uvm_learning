# Checkpoint 00: SystemVerilog Fundamentals

Test your knowledge of the fundamental concepts before moving on to UVM!

## ❓ Question 1: OOP Basics
What is the difference between a class, an object, and a handle in SystemVerilog?

*Your Answer:*


## ❓ Question 2: Shallow vs Deep Copy
Given the following code:
```systemverilog
class Inner; int x; endclass
class Outer; Inner in; endclass

Outer o1 = new();
o1.in = new();
o1.in.x = 10;
Outer o2 = new o1;
o2.in.x = 20;
```
What is the value of `o1.in.x` after this code executes? Explain why.

*Your Answer:*


## ❓ Question 3: Data Structures
You need to model a sparse memory space of 4GB (32-bit addresses) where only a few addresses are actually written to. Which SystemVerilog data structure is the best choice and why?

*Your Answer:*


## ❓ Question 4: Polymorphism
If a base class handle points to a derived class object, and a method is called that exists in both classes but is NOT marked as `virtual`, which method gets executed (the base class method or the derived class method)?

*Your Answer:*


## ❓ Question 5: Concurrent Assertions
Write a concurrent assertion property (just the property block) that checks: "Whenever signal `start` is high, signal `done` must go high exactly 5 clock cycles later." Assume the clock is `clk`.

*Your Answer:*
