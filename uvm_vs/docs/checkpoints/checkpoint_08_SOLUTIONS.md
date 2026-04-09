# Checkpoint 08 Solutions: Scoreboards and Coverage

**Q1: In an AXI testbench, why might a simple FIFO be insufficient for the scoreboard's expected transaction storage?**
*Solution:* AXI allows for out-of-order transaction completion, especially for reads or interleaved writes with different IDs. A FIFO assumes transactions complete in the exact order they were issued. An associative array (indexed by transaction ID) is needed to handle out-of-order completions.

**Q2: What is the purpose of the `uvm_subscriber` class in UVM?**
*Solution:* `uvm_subscriber` is a convenience base class. It automatically provides a `uvm_analysis_imp` and declares a pure virtual `write()` method. It is primarily used for creating Coverage Collectors and other passive analytical components, saving boilerplate code.

**Q3: Explain the difference between checking *correctness* and checking *completeness* in a verification environment.**
*Solution:*
*   **Correctness (Scoreboard):** Did the DUT do the right thing? (e.g., If I write 0xDEADBEEF to address 0x10, do I read back 0xDEADBEEF?).
*   **Completeness (Coverage):** Did we test all the things? (e.g., Did we perform writes to all valid address ranges? Did we test all possible burst lengths?).

**Q4: When defining functional coverage, what is the purpose of a `cross` coverage point?**
*Solution:* A `cross` coverage point ensures that combinations of different events happen together. For example, knowing you did a Read and knowing you did a Burst of length 4 is not enough; a cross ensures you specifically did a *Read with a Burst of length 4*.