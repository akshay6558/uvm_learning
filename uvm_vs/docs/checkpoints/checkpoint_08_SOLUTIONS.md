# Checkpoint 08 Solutions: SystemVerilog Data Structures & Coverage

1.  **Which data structure is best suited for implementing a FIFO, and why?**
    - **Answer:** A Queue (`[$]`). It has built-in methods (`push_back`, `pop_front`) optimized for adding and removing elements from the ends dynamically, exactly mimicking FIFO behavior.

2.  **Which data structure is best suited for a sparse memory model (e.g., storing data only at specific, non-contiguous addresses like 0x100 and 0xFF00)?**
    - **Answer:** An Associative Array. It only allocates memory for the specific indices (keys) that are written to, saving massive amounts of memory compared to a dynamic array that would need to be sized to `0xFF00` just to hold two values.

3.  **What is the difference between an immediate assertion and a concurrent assertion?**
    - **Answer:** Immediate assertions execute instantly like standard code inside procedural blocks (`always_comb`, `initial`), acting like advanced `if` statements. Concurrent assertions evaluate over time across multiple clock cycles, typically outside procedural blocks, and are used to check protocol timing rules.

4.  **In functional coverage, what is a `cross`?**
    - **Answer:** A cross coverage creates a matrix of two or more coverpoints to ensure that specific *combinations* of events occurred simultaneously (e.g., crossing `addr_range` with `read_write_enable` to ensure we tested reading AND writing to ALL address ranges).
