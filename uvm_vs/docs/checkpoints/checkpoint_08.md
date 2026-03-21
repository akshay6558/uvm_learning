# Checkpoint 8: Scoreboards and Analysis Ports

## Task 1: Understanding Scoreboards

### Question 1: Fill in the blanks

A scoreboard uses a **________** port to receive transactions. The method used to send these transactions from a monitor is **________**. This method is **________** (blocking/non-blocking).

---

## Task 2: Implement the Memory Scoreboard

### Requirement:
Complete `axi_scoreboard.sv` (TODO 1-4) by setting up the analysis implementation ports and creating the memory prediction model.

### Your Implementation (Paste snippet):

```systemverilog
// Analysis Ports Setup
// Paste code here:




```

```systemverilog
// write_master() function
// Paste code here:




```

```systemverilog
// write_slave() function
// Paste code here:




```

---

## Questions to Answer:

### 1. **Why do we use two separate analysis implementations (`_master`, `_slave`)?**
- Your answer:

### 2. **What would happen if we checked read data in `write_master` instead?**
- Your answer:

### 3. **Can a single `uvm_analysis_port` on a monitor send data to both a scoreboard and a coverage collector?**
- Your answer:

---

## Verification Questions:

### 1. **If the master writes 0xAABBCCDD to address 0x100, and the slave returns 0x11223344 for a read to address 0x100, what will the scoreboard output?**
- Your answer:

### 2. **Draw the connection path between a monitor and a scoreboard:**
- Monitor (`_________`) -> Agent -> Environment -> Scoreboard (`_________`)
