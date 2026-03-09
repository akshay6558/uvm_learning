# Chapter 2 Checkpoints: Solutions

## Questions

### Q1: The Monitor's Role
**What is the primary role of a Monitor in a UVM Agent? How does it differ from a Driver, and why doesn't the Driver just broadcast the data directly to the Scoreboard?**

**Solution:**
A Monitor passively observes the bus pins, reconstructs the `uvm_sequence_item`, and broadcasts it (via an Analysis Port) to components like Scoreboards or Coverage collectors.
Unlike the Driver, the Monitor does not drive pins; it only samples them. The Driver only knows what it *attempted* to drive (which might be corrupt or interrupted). The Monitor records what *actually* occurred on the physical bus, including responses from the DUT.

---

### Q2: Active vs Passive Agents
**Explain the difference between an Active Agent and a Passive Agent. When would you use a Passive Agent in a testbench?**

**Solution:**
An **Active** agent contains a Sequencer, Driver, and Monitor. It is responsible for driving stimulus into the DUT.
A **Passive** agent contains *only* a Monitor. It is used to observe an interface without driving it. This is extremely useful for internal interfaces within a larger SoC, or when another component (like an external RTL block or another VIP) is driving the bus, and you simply need to observe the traffic for coverage or scoreboarding.

---

### Q3: End of Simulation (Objections)
**If you start a long-running sequence in the `run_phase` without using objections, what will happen to the simulation? Why is the UVM objection mechanism considered superior to standard SystemVerilog `#delay` approaches for ending tests?**

**Solution:**
If no objections are raised, the simulation will exit the `run_phase` at time 0 and immediately end.
UVM objections (`raise_objection()` / `drop_objection()`) provide a synchronized, distributed way for any component in the testbench to say, "I am busy, don't stop the test." It's superior to `#delays` because you don't need to guess how long a test will take. The simulation ends exactly when all components agree they are finished.

---

### Q4: Drain Time
**What is "drain time" in UVM, and why is it essential for verifying protocols like AXI? What could happen if you don't use it?**

**Solution:**
"Drain time" is an additional buffer of time (`set_drain_time()`) that UVM waits *after* all objections have dropped to 0 before ending the `run_phase`.
For protocols like AXI, the final write transaction might be driven, and the sequence finishes (dropping its objection). However, the write response (`BVALID`/`BRESP`) might still be propagating back from the slave. Without drain time, the simulation stops before the Monitor captures that final response, leading to a false failure in the Scoreboard (which complains about missing responses).

---

### Q5: Post-Run Phases
**What happens during the `extract_phase` and `check_phase` in UVM? Can time advance during these phases?**

**Solution:**
Time does **not** advance (`#0`) during the `extract_phase` and `check_phase`.
- **`extract_phase`:** Used to extract data from scoreboards or coverage databases (e.g., retrieving the final count of unmatched transactions).
- **`check_phase`:** Used to perform final, end-of-test assertions or comparisons (e.g., checking that the unmatched transaction count is exactly 0). They ensure the test passes only if all data was properly resolved.