# Checkpoint 08: Scoreboards and TLM FIFOs - SOLUTIONS

## Solutions

1.  **What is the primary role of a scoreboard?**
    *   *Answer:* To compare expected behavior (predicted by a reference model) against actual behavior (observed from the DUT).

2.  **Why do we use `uvm_tlm_analysis_fifo` in a scoreboard instead of connecting the monitor's analysis port directly to an analysis export?**
    *   *Answer:* Because the expected transaction (from the master) and the actual transaction (from the slave) may arrive at different times. The FIFO buffers them until both are available for comparison. Direct connection using an `analysis_export` requires immediate processing via a `write()` function, which is often difficult when waiting for paired transactions.

3.  **In a typical AXI testbench, what transaction does the "Master FIFO" represent, and what transaction does the "Slave FIFO" represent?**
    *   *Answer:* Master FIFO represents the *expected* transaction (what the master initiated). Slave FIFO represents the *actual* transaction (how the DUT/slave responded).

4.  **What happens when you call `get()` on an empty `uvm_tlm_analysis_fifo`?**
    *   *Answer:* The execution of that thread blocks (suspends) until a transaction becomes available in the FIFO.

5.  **If a scoreboard detects a mismatch between expected and actual data, what UVM macro should be used to report it?**
    *   *Answer:* `uvm_error`. This flags a failure in the test without immediately aborting the simulation (unless the error limit is reached), allowing for more errors to be caught.
