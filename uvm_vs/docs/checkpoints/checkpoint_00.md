# Checkpoint 00: SystemVerilog Basics

Test your foundational SystemVerilog knowledge before jumping into UVM!

## Part 1: OOP Concepts

**Q1:** What is the primary difference between a class and an object?

**Q2:** In SystemVerilog, why do we use the `virtual` keyword when defining methods in a base class? What happens if we omit it and call the method using a base class handle pointing to a derived class object?

## Part 2: Data Structures

**Q3:** You need to store incoming network packets for processing. The number of packets varies wildly, and you need to process them in a First-In, First-Out (FIFO) order. Which SystemVerilog data structure is most appropriate?

**Q4:** How does an associative array differ from a dynamic array? Give an example use case for an associative array.

## Part 3: Copy and Clone

**Q5:** Consider the following code:
```systemverilog
Packet pkt_a = new();
Packet pkt_b = new pkt_a;
```
If `Packet` contains a handle to another object `Header hdr`, does `pkt_b` get its own separate `Header` object? Why or why not?

**Q6:** Explain the purpose of a custom `clone()` method. What two fundamental operations does it combine?

## Part 4: Coverage and Assertions

**Q7:** What is the difference between Code Coverage and Functional Coverage?

**Q8:** Write a simple SystemVerilog Assertion (SVA) property that states: If `request` goes high, `acknowledge` must go high exactly 2 clock cycles later.
