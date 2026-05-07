# Checkpoint 00: SystemVerilog Basics (Solutions)

## Solutions

### Q1: OOP Basics
**Q:** What is the difference between a `class` and an `object`?
**Answer:** A `class` is the blueprint or template that defines properties and methods. An `object` is a specific instance of that class allocated in memory during runtime.

### Q2: Polymorphism
**Q:** If a base class `Packet` has a virtual method `print()`, and a derived class `EthPacket` overrides `print()`, what happens if a `Packet` handle points to an `EthPacket` object and `print()` is called?
**Answer:** Because the method is declared as `virtual`, SystemVerilog resolves the method call based on the *object type* (EthPacket), not the *handle type* (Packet). Therefore, the `EthPacket`'s overridden `print()` method is executed.

### Q3: Data Structures
**Q:** When would you choose to use an associative array instead of a dynamic array? Provide a specific hardware verification scenario.
**Answer:** You use an associative array when the index space is huge and sparsely populated. A classic scenario is modeling a 4GB system memory (using 32-bit addresses). Allocating a dynamic array of 4GB is a waste of host memory if the test only writes to 10 specific addresses. An associative array only allocates memory for those 10 specific addresses written.

### Q4: Copying
**Q:** What is the difference between shallow copy and deep copy when an object contains a handle to another inner object?
**Answer:** A shallow copy (using `new`) only copies the top-level handles. The new object and the old object will both share the exact same inner object in memory. A deep copy (via a custom `copy()` method) creates a brand new inner object and copies its values, ensuring the two parent objects are completely independent.

### Q5: Assertions
**Q:** Write a concurrent assertion property that checks: "When signal `A` goes high, signal `B` must go high exactly 2 clock cycles later." Assume a clock `clk`.
**Answer:**
```systemverilog
property check_A_then_B;
  @(posedge clk) A |-> ##2 B;
endproperty
```
