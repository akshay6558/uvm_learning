# Checkpoint 7: AXI Burst Transactions

## Task 1: Understanding Burst Parameters

### Question 1: Fill in the missing values

Given an INCR burst with `AWADDR = 0x2000`, `AWLEN = 3`, `AWSIZE = 2`:
- Number of beats = ?
- Bytes per beat = ?
- Total bytes transferred = ?

### Question 2: Calculate Addresses
For the burst above, what are the addresses of the 4 beats?
- Beat 0: `0x____`
- Beat 1: `0x____`
- Beat 2: `0x____`
- Beat 3: `0x____`

---

## Task 2: Implement Burst Sequences

### Requirement:
Complete `axi_burst_seq.sv` (TODO 1 and 2) to generate both INCR and WRAP bursts.

### Your Implementation (Paste snippet):

```systemverilog
// INCR Burst Generation
// Paste code here:




```

```systemverilog
// WRAP Burst Generation
// Paste code here:




```

---

## Questions to Answer:

### 1. **What happens if you specify a WRAP burst length of 5?**
- Your answer:

### 2. **Why must the start address of a WRAP burst be aligned to the burst size?**
- Your answer:

### 3. **Give a real-world use case for a FIXED burst.**
- Your answer:

---

## Verification Questions:

### 1. **In a 32-bit data bus system, what is the maximum valid value for AWSIZE?**
- Your answer:

### 2. **Draw the expected address sequence for a WRAP burst with start address 0x08, length 4 (AWLEN=3), size 4 bytes:**
- `0x08` -> `0x__` -> `0x__` -> `0x__`
