# Checkpoint 8 Solutions: Scoreboards and Analysis Ports

## Task 1: Understanding Scoreboards

### Question 1: Fill in the blanks

A scoreboard uses a **`uvm_analysis_imp`** port to receive transactions. The method used to send these transactions from a monitor is **`write()`**. This method is **non-blocking**.

---

## Task 2: Implement the Memory Scoreboard

**(Refer to `axi_scoreboard_SOLUTION.sv` for the code implementation)**

---

## Questions to Answer:

### 1. **Why do we use two separate analysis implementations (`_master`, `_slave`)?**
- Answer: Because the master and slave monitors provide different types of information at different times. The master tells us the *intent* (write request), while the slave tells us the *result* (read response). Separate imps let us handle these streams independently in `write_master` and `write_slave`.

### 2. **What would happen if we checked read data in `write_master` instead?**
- Answer: The master monitor observes the request (address phase). The read data hasn't been provided by the slave yet! We must wait for the read response (which the slave monitor observes) to check the data.

### 3. **Can a single `uvm_analysis_port` on a monitor send data to both a scoreboard and a coverage collector?**
- Answer: Yes. A `uvm_analysis_port` has a one-to-many relationship, so multiple `uvm_analysis_imp` ports from different components can subscribe to it.

---

## Verification Questions:

### 1. **If the master writes 0xAABBCCDD to address 0x100, and the slave returns 0x11223344 for a read to address 0x100, what will the scoreboard output?**
- Answer: It will report a Mismatch! The predictor model (memory) expected 0xAABBCCDD, but the actual result was 0x11223344.

### 2. **Draw the connection path between a monitor and a scoreboard:**
- Monitor (`uvm_analysis_port`) -> Agent -> Environment -> Scoreboard (`uvm_analysis_imp`)
