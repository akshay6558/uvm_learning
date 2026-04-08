# Checkpoint 00 Solutions: SystemVerilog Basics

## Part 1: OOP Concepts

**Q1:** What is the primary difference between a class and an object?
> **Answer:** A **class** is a blueprint or template defined in code (it does not exist in memory during runtime). An **object** is a specific instance of that class created dynamically in memory using the `new()` function.

**Q2:** In SystemVerilog, why do we use the `virtual` keyword when defining methods in a base class? What happens if we omit it and call the method using a base class handle pointing to a derived class object?
> **Answer:** The `virtual` keyword enables **polymorphism**. It tells the simulator to look at the *actual object type* in memory to decide which method to execute, rather than looking at the *handle type*. If omitted, calling the method using a base class handle will always execute the base class method, ignoring any overrides in the derived class.

## Part 2: Data Structures

**Q3:** You need to store incoming network packets for processing. The number of packets varies wildly, and you need to process them in a First-In, First-Out (FIFO) order. Which SystemVerilog data structure is most appropriate?
> **Answer:** A **Queue**. Queues can grow/shrink dynamically and have built-in methods like `push_back()` and `pop_front()` which are perfect for FIFO behavior.

**Q4:** How does an associative array differ from a dynamic array? Give an example use case for an associative array.
> **Answer:** A dynamic array is indexed sequentially (0, 1, 2...) and is allocated in one contiguous block of memory. An associative array allocates memory only when a specific index (key) is written to, and the index can be non-sequential or even a different data type (like a string).
> **Use Case:** Modeling a sparse memory (e.g., writing to memory address `32'hFFFF_0000` and `32'h0000_1000` without allocating the billions of unused addresses in between).

## Part 3: Copy and Clone

**Q5:** Consider the following code:
```systemverilog
Packet pkt_a = new();
Packet pkt_b = new pkt_a;
```
If `Packet` contains a handle to another object `Header hdr`, does `pkt_b` get its own separate `Header` object? Why or why not?
> **Answer:** **No.** `new pkt_a` performs a **shallow copy**. It copies the properties of `pkt_a` into `pkt_b`. Because `hdr` is a handle (a pointer), it simply copies the pointer. Both `pkt_a.hdr` and `pkt_b.hdr` now point to the exact same `Header` object in memory.

**Q6:** Explain the purpose of a custom `clone()` method. What two fundamental operations does it combine?
> **Answer:** A `clone()` method is used to create an exact, independent duplicate (deep copy) of an object. It combines two operations:
> 1. Instantiating a new object (`new()`).
> 2. Deep copying the data from the current object into the new object.

## Part 4: Coverage and Assertions

**Q7:** What is the difference between Code Coverage and Functional Coverage?
> **Answer:** **Code Coverage** is automatically extracted by the simulator and tells you if lines of code, branches, or conditions were executed. **Functional Coverage** is user-defined (using covergroups/coverpoints) and tells you if specific *features or scenarios* of the design specification were tested.

**Q8:** Write a simple SystemVerilog Assertion (SVA) property that states: If `request` goes high, `acknowledge` must go high exactly 2 clock cycles later.
> **Answer:**
```systemverilog
property req_ack_prop;
  @(posedge clk) request |-> ##2 acknowledge;
endproperty
```
