# Checkpoint 7 Solutions: AXI Burst Transactions

## Task 1: Understanding Burst Parameters

### Question 1: Fill in the missing values

Given an INCR burst with `AWADDR = 0x2000`, `AWLEN = 3`, `AWSIZE = 2`:
- Number of beats = **4** (AWLEN + 1)
- Bytes per beat = **4 bytes** (2^2)
- Total bytes transferred = **16 bytes** (4 beats * 4 bytes/beat)

### Question 2: Calculate Addresses
For the burst above, what are the addresses of the 4 beats?
- Beat 0: `0x2000`
- Beat 1: `0x2004`
- Beat 2: `0x2008`
- Beat 3: `0x200C`

---

## Task 2: Implement Burst Sequences

**(Refer to `axi_burst_seq_SOLUTION.sv` for the code implementation)**

---

## Questions to Answer:

### 1. **What happens if you specify a WRAP burst length of 5?**
- Answer: It is an invalid configuration. The AXI protocol dictates that WRAP bursts must have a length of 2, 4, 8, or 16 beats.

### 2. **Why must the start address of a WRAP burst be aligned to the burst size?**
- Answer: To ensure that the boundary calculations remain simple and the wrap point always falls on a natural boundary defined by the total size of the transaction. Unaligned WRAP bursts are not supported by the specification.

### 3. **Give a real-world use case for a FIXED burst.**
- Answer: Reading from or writing to a peripheral FIFO where all data needs to go to the exact same memory-mapped address.

---

## Verification Questions:

### 1. **In a 32-bit data bus system, what is the maximum valid value for AWSIZE?**
- Answer: 2 (representing 2^2 = 4 bytes, which matches the 32-bit bus width).

### 2. **Draw the expected address sequence for a WRAP burst with start address 0x08, length 4 (AWLEN=3), size 4 bytes:**
- `0x08` -> `0x0C` -> `0x00` -> `0x04`
  - (The wrap boundary is 0x00, total bytes = 16. The burst starts at 0x08, goes to 0x0C, hits the boundary of the 16-byte block, and wraps around to 0x00.)
