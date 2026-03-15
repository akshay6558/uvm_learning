# Checkpoint 07 Solutions: Scoreboards and TLM

---

### Question 1: TLM Connections
In UVM, what type of port does a monitor use to send transactions out, and what type of port/export does a scoreboard use to receive them?

**Solution:**
A monitor uses a `uvm_analysis_port` to broadcast transactions (using `write()`). A scoreboard uses a `uvm_analysis_export` (or a `uvm_tlm_analysis_fifo`) to receive those transactions.

---

### Question 2: `uvm_tlm_analysis_fifo` vs `uvm_analysis_export`
Why might you choose to instantiate a `uvm_tlm_analysis_fifo` in your scoreboard instead of just using a basic `uvm_analysis_export` and a `write()` function?

**Solution:**
A `uvm_tlm_analysis_fifo` provides a buffer. This is essential when transactions from the master and slave might arrive out of order or at different times (e.g., pipelining). By using FIFOs, the scoreboard can use `get()` to block and wait for transactions to arrive in an orderly fashion in its `run_phase()`. A simple `analysis_export` with a `write()` function requires immediate processing upon receipt, which can be difficult if the reference data or the other side of the transaction isn't ready yet.

---

### Question 3: Reference Model Data Structures
If you are building a scoreboard to verify a basic RAM (Random Access Memory), what SystemVerilog data structure is most commonly used to represent the "Golden Model" (the reference memory)? Why?

**Solution:**
An **associative array** is the most common choice (e.g., `bit [31:0] ref_mem [int]`). It allows mapping 32-bit (or larger) addresses directly to their corresponding data values without needing to allocate memory for the entire address space (which would be computationally impossible for large address spaces). It only consumes memory for addresses actually accessed during the test.

---

### Question 4: Scoreboard Comparison Logic
In an AXI system, a scoreboard receives a transaction indicating a WRITE occurred to address `32'h1000` with data `32'hDEADBEEF`. What action should the scoreboard take upon receiving this transaction? What should it do later if it receives a READ transaction to address `32'h1000`?

**Solution:**
Upon receiving the WRITE transaction, the scoreboard should update its internal reference model (e.g., `ref_mem[32'h1000] = 32'hDEADBEEF;`). Later, upon receiving the READ transaction for address `32'h1000`, the scoreboard should look up `ref_mem[32'h1000]` and compare its value (`32'hDEADBEEF`) with the actual read data (`rdata`) returned by the slave. If they match, report a pass (`uvm_info`); if they differ, report a failure (`uvm_error`).
