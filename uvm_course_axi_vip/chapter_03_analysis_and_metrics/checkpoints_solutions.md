# Chapter 3 Checkpoints: Solutions

## Questions

### Q1: The Scoreboard's Purpose
**In UVM, why do we use a Scoreboard to verify data instead of just putting assertions in the Driver or Monitor? What happens if you have multiple monitors?**

**Solution:**
The Scoreboard is the centralized point of truth. It receives data from multiple sources (e.g., AXI Master Monitor and AXI Slave Monitor) and compares them. The Driver only knows what it *sent*, not what was *received*. The Monitor only knows what *happened* on one interface, not the *expected* result. The Scoreboard computes the expected behavior and compares it against actual behavior.

---

### Q2: Analysis Ports vs. FIFOs
**If an Analysis Port uses a `write()` function which is non-blocking (`void`), how can a Scoreboard process transactions sequentially if it needs to do complex, time-consuming math to calculate expected values? What UVM component helps here?**

**Solution:**
Because `write()` is non-blocking, it must execute immediately. If the Scoreboard needs to process transactions sequentially (using `run_phase`), it uses a `uvm_tlm_analysis_fifo`. The Monitor's `write()` method automatically pushes the item into the FIFO. The Scoreboard's `run_phase` thread can then use the blocking `fifo.get(trans)` method to pull items out one by one at its own pace.

---

### Q3: Reference Models
**What is a Reference Model in a Scoreboard, and how would you implement a simple one for an AXI Slave Memory?**

**Solution:**
A Reference Model is a high-level software representation of the DUT's expected behavior. For an AXI Slave Memory, a simple Reference Model can be an associative array in SystemVerilog (`bit [31:0] memory [int];`). When a write transaction arrives at the Scoreboard, you update the array (`memory[addr] = wdata`). When a read transaction arrives, you look up the expected data (`expected_data = memory[addr]`) and compare it against the actual `rdata`.

---

### Q4: Code Coverage vs. Functional Coverage
**If you achieve 100% Code Coverage (all RTL lines and branches were executed), do you also have 100% Functional Coverage? Explain why or why not with an example.**

**Solution:**
No. 100% Code Coverage simply means the simulator touched every line of code. It does NOT mean you tested all functional scenarios.
**Example:** An ALU might have code that adds two numbers. You might test `1 + 1` and hit 100% line coverage for the addition block. But you haven't tested `0xFFFFFFFF + 1` (overflow), `0 + 0`, or `-1 + 1`. Functional Coverage ensures you hit those specific, meaningful corner cases.

---

### Q5: Coverage Collection Location
**Where should you sample functional coverage in a UVM Testbench? Why shouldn't you sample coverage in the Sequence right after `req.randomize()`?**

**Solution:**
Functional coverage should generally be sampled from the **Monitor's** analysis port (or a dedicated coverage collector attached to it).
You should **never** sample coverage in the Sequence right after randomization because a transaction might be generated but never successfully driven onto the bus (e.g., the simulation ends, or a higher priority sequence interrupts). Coverage must represent what *actually* occurred on the physical interface, which only the Monitor sees.