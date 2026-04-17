# Checkpoint 8: Scoreboards and Predictors - SOLUTIONS

## Questions

**Q1: What are the two main conceptual components inside a typical scoreboard?**
*Solution:* The Predictor (which calculates the expected output based on inputs) and the Evaluator (which compares the actual output from the DUT against the expected output).

**Q2: A monitor uses `uvm_analysis_port`. What does a scoreboard typically use to receive transactions?**
*Solution:* It uses `uvm_analysis_imp` (Implementation), or it connects to a `uvm_tlm_analysis_fifo` which handles the implementation internally.

**Q3: If a scoreboard needs to receive transactions from both a Master Agent and a Slave Agent, how does it handle the two different input streams?**
*Solution:* Because a component cannot have two identical `write()` functions, the scoreboard typically uses two separate `uvm_tlm_analysis_fifo` instances, or it uses the `` `uvm_analysis_imp_decl ` macro to declare custom suffixes for the write functions (e.g., `write_master` and `write_slave`).

**Q4: Why do we often use `uvm_tlm_analysis_fifo` inside a scoreboard instead of implementing the `write()` function directly via `uvm_analysis_imp`?**
*Solution:* FIFOs decouple the timing of the monitor from the scoreboard. The monitor can write at any time, and the scoreboard's `run_phase` can read (`get()`) from the FIFOs at its own pace, effectively buffering transactions if they arrive out-of-order or in bursts.

---

## Code Practice

**What happens if the Master sends 5 consecutive Write transactions before the Slave responds? Why does this code fail?**
*Solution:* The code will hang. `get()` is a blocking task. If the code calls `slave_fifo.get(s_item)` immediately after `master_fifo.get(m_item)`, it will block waiting for a slave response. If the master sends multiple transactions back-to-back before the slave responds, the scoreboard will miss the subsequent master transactions. The evaluation and prediction should run in separate parallel threads (`fork...join_none`) to allow independent processing of master and slave streams.
