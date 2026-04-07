# Checkpoint 00: SystemVerilog Foundation - SOLUTIONS

## Question 1: OOP & Copying
**What is the difference between a shallow copy and a deep copy in SystemVerilog? Why is a deep copy necessary when copying objects that contain handles to other objects?**

**Solution:**
A shallow copy (`obj2 = new obj1`) only copies the top-level properties. If `obj1` contains a handle to an inner object, the handle address is copied, meaning both `obj1` and `obj2` point to the same inner object.
A deep copy recursively creates new instances of all inner objects and copies their values. It is necessary so that modifying the inner object of `obj2` does not inadvertently corrupt the state of `obj1`.

## Question 2: Data Structures
**Which data structure would you use to model a sparse 4GB memory map, and why?**

**Solution:**
An **associative array** (e.g., `byte memory[longint];`). A 4GB memory map is too large to allocate contiguously in a dynamic array or queue without running out of host memory. An associative array only allocates memory for the addresses that are actually written to or accessed, making it highly efficient for sparse memory modeling.

## Question 3: Assertions
**Explain the difference between an immediate assertion and a concurrent assertion. Give a brief example scenario for each.**

**Solution:**
*   **Immediate Assertion**: Evaluated instantaneously like standard procedural code.
    *   *Example*: Inside a function or combinational block, checking `assert(ptr != null)` before dereferencing a pointer.
*   **Concurrent Assertion**: Evaluated over time, synchronized to a clock edge.
    *   *Example*: Checking a bus protocol rule like "After `req` goes high, `ack` must go high within 5 clock cycles" (`req |-> ##[1:5] ack`).

## Question 4: Coverage
**What is the purpose of `bins` in functional coverage, and why might you define explicit bins instead of relying on automatic bins for a 32-bit address field?**

**Solution:**
`bins` group values together to track whether a specific condition or range was hit. For a 32-bit address, auto-binning might create 64 default bins that don't align with meaningful design boundaries (like RAM vs ROM ranges). Furthermore, creating a bin for every single of the $2^{32}$ possible addresses is impossible. Explicit bins let the verification engineer verify that specific ranges (e.g., `bins rom_space = {[32'h0000 : 32'h1FFF]}`) were exercised.
