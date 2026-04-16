# Checkpoint 07: SystemVerilog Foundations

Test your knowledge of the SystemVerilog concepts covered in Phase 3.

## Question 1: Object Creation
What is the difference between declaring a class handle and instantiating an object? Give a brief code example.

## Question 2: Shallow vs Deep Copy
You have a class `Packet` that contains a handle to a `Header` object.
If you perform a shallow copy (`Packet p2 = new p1;`), what happens to the `Header` object? Why is this usually bad in a UVM testbench?

## Question 3: Polymorphism
You have a base class `Animal` and a derived class `Dog`.
`Animal` has a `virtual function void speak()`.
`Dog` overrides `speak()`.
If you do:
```systemverilog
Animal a;
Dog d = new();
a = d;
a.speak();
```
Which `speak()` function executes and why?

## Question 4: SVA Handshake
Write a concurrent assertion that states: If `REQ` is high, then `ACK` must be high within 1 to 3 clock cycles.

## Question 5: Covergroups
Where are covergroups typically instantiated in a standard UVM Agent architecture, and why?
