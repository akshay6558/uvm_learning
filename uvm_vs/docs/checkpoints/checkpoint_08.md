# Checkpoint 8: UVM Scoreboard

## Task 1: Complete the Scoreboard Implementation

### Instructions:
Complete the `axi_scoreboard.sv` file in the `phase3_verification` directory by implementing the `// TODO` sections in the `run_phase` and `build_phase` tasks.

### Your implementation of the AXI write check logic:

```systemverilog
// Paste your code for checking an AXI write transaction here:




```

---

## Questions to Answer:

### 1. **Why does the scoreboard need an internal memory model (like an associative array)?**
- Your answer:

### 2. **What is the purpose of the `uvm_tlm_analysis_fifo` in the scoreboard?**
- Your answer:

### 3. **If the scoreboard receives a read transaction for an address that has NOT been written to yet, how should it handle it?**
- Your answer:

### 4. **How are `uvm_analysis_export` and `uvm_analysis_port` different?**
- Your answer:

---

## Challenge:

Modify your scoreboard to also track the number of successful reads, failed reads, and total writes, and print these statistics in the `report_phase`.

```systemverilog
// Paste your code for the report_phase here:




```
