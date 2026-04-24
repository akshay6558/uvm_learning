# Checkpoint 8: Scoreboards and FIFOs - SOLUTIONS

## 📝 Questions & Answers

### Q1: What is the purpose of using a `uvm_tlm_analysis_fifo` in a scoreboard instead of just implementing a `write()` function directly?
**Answer:**
Because analysis port `write()` calls are non-blocking, a scoreboard might need to wait for a matching transaction from another interface before it can perform a comparison. The FIFO buffers the incoming transactions safely until the scoreboard's `run_phase` is ready to pull (`get()`) and compare them.

---

### Q2: If you use the `get()` method on a `uvm_tlm_analysis_fifo` and the FIFO is empty, what happens?
**Answer:**
The `get()` method is a blocking task. It will suspend the execution of the calling process (e.g., the scoreboard's `run_phase` loop) and wait until a transaction is placed into the FIFO.

---

### Q3: What is the difference between a Predictor and a Comparator within the context of checking?
**Answer:**
A Predictor takes incoming stimulus (often from a master monitor) and calculates what the DUT *should* output based on a reference model. A Comparator simply takes two transactions (an expected one from the predictor and an actual one from a slave monitor) and checks if they match.

---

### Q4: In an AXI testbench, if the scoreboard compares the expected transaction to the actual transaction, where does the expected transaction usually come from?
**Answer:**
The expected transaction usually originates from the Master Agent's monitor (which observes what was requested). This request is passed through a reference model/predictor to determine the expected response, which is then compared against the actual response observed by the Slave Agent's monitor.
