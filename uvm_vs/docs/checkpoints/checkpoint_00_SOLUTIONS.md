# Phase 0 Checkpoint: SystemVerilog Basics - SOLUTIONS

## Solutions

1.  **OOP:** What is the difference between declaring a class variable (e.g., `transaction tr;`) and calling the `new()` function?
    *   *Answer:* Declaring a class variable only creates a **handle** (a pointer). At this point, it points to `null`. Calling the `new()` function actually allocates memory and creates the **object**. The handle is then assigned to point to this new object.

2.  **Data Structures:** If you need to model a 4GB memory space but your test will only ever read/write to 5 specific addresses, which data structure should you use and why?
    *   *Answer:* An **Associative Array**. A static or dynamic array would attempt to allocate contiguous memory for the entire 4GB space, crashing the simulator. An associative array only allocates memory for the specific index keys that are written to, making it perfect for sparse memory modeling.

3.  **Queues:** What are the two main methods used to add data to a queue?
    *   *Answer:* `push_back()` (adds to the end) and `push_front()` (adds to the beginning).

4.  **Copying:** You have a `packet` object `p1` that contains a handle to a `header` object. You perform `p2 = new p1;`. If you modify `p2.header.address`, will `p1.header.address` also change? Why or why not?
    *   *Answer:* **Yes.** `p2 = new p1;` performs a *shallow copy*. It copies the scalar values and the *handle* to the header object, but it does not duplicate the header object itself. Both `p1` and `p2` share the exact same `header` object in memory. A deep copy (custom `clone()` method) would be required to duplicate the internal object.

5.  **Assertions:** Explain what this assertion checks: `property p1; @(posedge clk) a |-> ##[1:2] b; endproperty`
    *   *Answer:* On every positive edge of the clock, if signal `a` is true (overlapping implication `|->`), then signal `b` must become true within 1 to 2 clock cycles.

6.  **Coverage:** What is the difference between a `covergroup` and a `coverpoint`?
    *   *Answer:* A **covergroup** is the outer container block that defines the overall coverage model and specifies when to sample data (e.g., `@(posedge clk)`). A **coverpoint** exists inside a covergroup and specifies a specific variable or expression (e.g., `state` or `address`) that you want to track the values of using bins.
