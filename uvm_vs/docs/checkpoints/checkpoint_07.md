# Checkpoint 7: AXI Monitor

## Task 1: Complete the Monitor Implementation

### Instructions:
Complete the `axi_monitor.sv` file in the `phase3_verification` directory by implementing the `// TODO` sections in the `run_phase` task.

### Your implementation of the AXI write transaction capture:

```systemverilog
// Paste your code for capturing an AXI write transaction here:




```

---

## Questions to Answer:

### 1. **Why does the monitor use an `uvm_analysis_port` instead of a regular UVM port/export?**
- Your answer:

### 2. **What happens if a component (like a scoreboard) is NOT connected to the monitor's analysis port when it calls `write()`?**
- Your answer:

### 3. **Why is it important for the monitor to only sample signals on the clock edge, rather than reacting to asynchronous signal changes?**
- Your answer:

### 4. **In AXI, what condition signifies that a data transfer has occurred on a channel (e.g., the write data channel)?**
- Your answer:

---

## Challenge:

Modify your monitor to capture read transactions in addition to write transactions.

```systemverilog
// Paste your code for capturing an AXI read transaction here:




```
