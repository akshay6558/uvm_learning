# Checkpoint 8: Scoreboards and FIFOs - SOLUTIONS

## Questions

1. **Exports vs Ports:** Why does a scoreboard use `uvm_analysis_export` instead of `uvm_analysis_port`?

   **Solution:**
   In UVM TLM, a *port* initiates communication (sends data), while an *export* provides the implementation for receiving communication. Since the scoreboard is the destination receiving transactions from the monitor, it must use an export.

2. **TLM FIFOs:** What is the purpose of using `uvm_tlm_analysis_fifo` in the scoreboard? Why not just have the export call a `write()` function directly?

   **Solution:**
   Using a FIFO decouples the timing of the monitor and the scoreboard. Expected and actual transactions might arrive at different times (e.g., due to pipelining in the DUT). The FIFO buffers these transactions safely until the scoreboard's `run_phase` loop is ready to pull them out and compare them.

3. **Blocking vs Non-Blocking:** In the scoreboard's `run_phase`, is the FIFO's `get()` method blocking or non-blocking? What happens if you call `get()` on an empty FIFO?

   **Solution:**
   The `get()` method is blocking. If the FIFO is empty, the `get()` call will block (suspend execution of the thread) until an item is pushed into the FIFO by a connected monitor.

4. **Reference Model:** In our AXI scoreboard, how do we model the memory to verify read operations against previous write operations?

   **Solution:**
   We use an internal associative array (e.g., `logic [31:0] memory [logic [31:0]];`). When a write transaction occurs, we store the `wdata` at the corresponding `addr` index in the array. When a read transaction occurs, we look up the `addr` in the array to find the expected data, and compare it against the actual `rdata` returned from the DUT.
