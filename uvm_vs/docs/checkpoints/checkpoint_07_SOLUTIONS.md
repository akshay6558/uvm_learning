# Checkpoint 7: Scoreboards and Data Verification - SOLUTIONS

## Part 1: Theory Questions

### Question 1
Why do we use `uvm_tlm_analysis_fifo` in a scoreboard that receives data from multiple monitors, instead of just using standard `uvm_analysis_export`?
- **Solution:** A standard `uvm_analysis_export` must be connected to an implementation that provides a `write()` function. If a scoreboard has multiple exports connected to different monitors, they would all try to call the same `write()` function, making it difficult to distinguish the source. `uvm_tlm_analysis_fifo` buffers the incoming transactions and provides independent `get()` interfaces, allowing the scoreboard to run parallel threads to process traffic from each monitor separately. (Alternatively, you can use `uvm_analysis_imp_decl` macros to create uniquely named write functions, but FIFOs are often simpler).

### Question 2
What SystemVerilog data structure is best suited for modeling a large, sparse 32-bit address memory space in the scoreboard's reference model?
- **Solution:** An **associative array** (e.g., `bit [31:0] ref_memory [bit [31:0]];`). It only allocates memory for addresses that are actually accessed, preventing the need to allocate 4GB of memory for a sparse test.

### Question 3
In which UVM phase does the `axi_env` connect the monitor's analysis port to the scoreboard's analysis export?
- **Solution:** The **`connect_phase`**. Ports and exports must be instantiated in the `build_phase` before they can be connected in the `connect_phase`.

### Question 4
Why does the scoreboard need a queue (`[$]`) to track pending reads?
- **Solution:** AXI is a decoupled protocol. A master issues a read request (address), and the slave responds later with the read data. The slave response item might not contain the address, or the scoreboard needs to enforce order. The queue remembers the sequence of requested addresses so that when a response arrives, the scoreboard knows which address it corresponds to and can look up the expected data in the reference model.

---

## Part 2: Practical Implementation

Please refer to `uvm_vs/phase3_scoreboards/axi_scoreboard_SOLUTIONS.sv` for the complete, correct implementation of the scoreboard.
