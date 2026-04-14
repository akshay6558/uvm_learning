# Checkpoint 8: Scoreboards and FIFOs

## Questions

1. **Exports vs Ports:** Why does a scoreboard use `uvm_analysis_export` instead of `uvm_analysis_port`?

   **Your Answer:**
   ```

   ```

2. **TLM FIFOs:** What is the purpose of using `uvm_tlm_analysis_fifo` in the scoreboard? Why not just have the export call a `write()` function directly?

   **Your Answer:**
   ```

   ```

3. **Blocking vs Non-Blocking:** In the scoreboard's `run_phase`, is the FIFO's `get()` method blocking or non-blocking? What happens if you call `get()` on an empty FIFO?

   **Your Answer:**
   ```

   ```

4. **Reference Model:** In our AXI scoreboard, how do we model the memory to verify read operations against previous write operations?

   **Your Answer:**
   ```

   ```
