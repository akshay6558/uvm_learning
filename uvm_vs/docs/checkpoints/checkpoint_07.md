# Checkpoint 7: Scoreboards and Data Verification

Welcome to Phase 3! Now that we can generate traffic and respond to it, we need an automated way to verify that the data we read back matches what we wrote.

## Part 1: Theory Questions

### Question 1
Why do we use `uvm_tlm_analysis_fifo` in a scoreboard that receives data from multiple monitors, instead of just using standard `uvm_analysis_export`?
- **Your Answer:**

### Question 2
What SystemVerilog data structure is best suited for modeling a large, sparse 32-bit address memory space in the scoreboard's reference model?
- **Your Answer:**

### Question 3
In which UVM phase does the `axi_env` connect the monitor's analysis port to the scoreboard's analysis export?
- **Your Answer:**

### Question 4
Why does the scoreboard need a queue (`[$]`) to track pending reads?
- **Your Answer:**

---

## Part 2: Practical Implementation

### Task: Implement the Scoreboard

Open `uvm_vs/phase3_scoreboards/axi_scoreboard.sv` and complete the `// TODO` items.

1. **TODO 1 & 3**: Declare and instantiate the TLM analysis FIFOs for the master and slave.
2. **TODO 2**: Declare an associative array `ref_memory` mapping a 32-bit address to 32-bit data.
3. **TODO 4 & 5**: In `process_master_traffic()`, get items from the master FIFO. If it's a write, store `wdata` at `addr` in the `ref_memory`. If it's a read request, push the `addr` into a `pending_reads` queue.
4. **TODO 6 & 7**: In `process_slave_traffic()`, get items from the slave FIFO. Pop the oldest address from `pending_reads`. Compare the slave's `rdata` against the `ref_memory[addr]`. If the address doesn't exist in `ref_memory`, assume the expected data is `0`. Print a `uvm_error` if they don't match.

*Once you have attempted the implementation, you can compare your code against `uvm_vs/phase3_scoreboards/axi_scoreboard_SOLUTIONS.sv`.*
