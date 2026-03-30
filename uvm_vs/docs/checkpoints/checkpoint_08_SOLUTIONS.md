# Checkpoint 8: SOLUTIONS - Scoreboards and TLM Checking

## ✅ Question Answers

### 1. What is the primary purpose of a `uvm_scoreboard`?
**Correct Answer:** The primary purpose of a scoreboard is to act as the self-checking mechanism in the testbench. It compares the actual behavior of the DUT (observed via monitors) against the expected behavior (predicted by a reference model) to verify correctness.

### 2. Why is it common to use a `uvm_tlm_analysis_fifo` inside a scoreboard instead of just a basic `uvm_analysis_export`?
**Correct Answer:** The monitor's `write()` call is non-blocking. If the scoreboard is busy processing a previous transaction (e.g., performing a complex comparison) and only has a basic export, it might miss the newly broadcast transaction. A `uvm_tlm_analysis_fifo` acts as a buffer, safely storing incoming transactions until the scoreboard's `run_phase` thread is ready to `get()` and process them.

### 3. In which UVM phase does the physical connection between a monitor's `uvm_analysis_port` and a scoreboard's export/FIFO happen?
**Correct Answer:** The physical connection happens in the `connect_phase` of a higher-level component, typically the `uvm_env`.
```systemverilog
// Inside env connect_phase:
agent.monitor.ap.connect(scoreboard.fifo.analysis_export);
```

### 4. What is a "Reference Model" in the context of a scoreboard? Give an example.
**Correct Answer:** A reference model is a software representation of the DUT's expected functionality. It predicts what the DUT *should* do based on the input stimulus.
**Example:** For a memory DUT, the reference model is often just an associative array in SystemVerilog (`bit [31:0] mem [int]`). When the scoreboard sees a write transaction, it updates the array. When it sees a read, it expects the DUT to return the value stored in that array.

### 5. If a monitor broadcasts a transaction using `ap.write(tr)`, what happens if no components are connected to that `uvm_analysis_port`?
**Correct Answer:** Nothing happens, and that is completely fine! The `write()` function of an unconnected `uvm_analysis_port` simply returns immediately without causing an error. This decoupled nature is a key feature of analysis ports.
