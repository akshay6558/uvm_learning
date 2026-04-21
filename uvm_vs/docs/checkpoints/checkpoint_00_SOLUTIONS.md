# Checkpoint 00: SystemVerilog Foundations - SOLUTIONS

1.  **OOP:** What is the primary purpose of making a class method `virtual`?
    *   **Answer:** To enable polymorphism. It ensures that when a method is called using a base class handle, if that handle is pointing to an extended class object, the extended class's version of the method is executed, not the base class's.

2.  **OOP:** Explain the difference between an *object* and a *handle*.
    *   **Answer:** An object is the actual instance of a class allocated in memory, containing the actual data. A handle is a pointer or reference to that object in memory.

3.  **Data Structures:** If you need to store configuration objects for 1000 different addresses, but the addresses are scattered across a 4GB memory map, which SystemVerilog data structure is most appropriate and why?
    *   **Answer:** An associative array. It allocates memory sparsely (only for the indices actually used), preventing out-of-memory errors that would occur if you tried to create a dynamic array sized for 4GB.

4.  **Copy/Clone:** You perform `pkt_b = new pkt_a;`. If `pkt_a` contains a handle `header_h` pointing to a header object, does `pkt_b.header_h` point to a new object or the same object? What kind of copy is this?
    *   **Answer:** It points to the *same* object. This is a *shallow copy*.

5.  **Assertions:** What is the fundamental difference in when an immediate assertion is checked versus a concurrent assertion?
    *   **Answer:** Immediate assertions are evaluated procedurally at the exact moment the simulation executes that line of code. Concurrent assertions are evaluated continuously over time, synchronized to a specific clock edge.

6.  **Coverage:** What does `cross` coverage allow you to verify that individual `coverpoint`s do not?
    *   **Answer:** It verifies that a specific *combination* of events happened simultaneously (e.g., Coverpoint A was hit while Coverpoint B was in a specific state), which is critical for corner cases.
