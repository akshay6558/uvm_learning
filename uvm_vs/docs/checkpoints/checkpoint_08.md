# Checkpoint 8: Scoreboards & Predictors

## Task 1: Understanding Scoreboard Concepts

### Question 1: What are the primary functions of a UVM Scoreboard?
- Your answer:

### Question 2: Fill in the comparison table

| Aspect | Monitor | Scoreboard |
|--------|---------|------------|
| Connects to Virtual Interface? | Yes | ? |
| Modifies Transactions? | Yes | ? |
| Uses analysis_port? | Yes | ? |
| Evaluates Correctness? | No | ? |

---

## Task 2: Implement Scoreboard Logic

### Instructions:
Complete the `axi_scoreboard.sv` file by implementing the `run_phase` to compare expected and actual AXI transactions.

### Your Implementation:

```systemverilog
virtual task run_phase(uvm_phase phase);
  axi_seq_item exp_tr, act_tr;

  forever begin
    // YOUR CODE HERE
    // Wait for data from both FIFOs
    // Compare
    // Log result

  end
endtask
```

---

## Questions to Answer:

### 1. **Why does the Scoreboard use `tlm_analysis_fifo` instead of directly implementing the `write()` function?**
- Your answer:

### 2. **What happens if the actual data stream is faster than the expected data stream?**
- Your answer:

### 3. **How does the Scoreboard handle dropped or lost transactions?**
- Your answer:

### 4. **Should the Scoreboard's Predictor model RTL-specific timing?**
- Your answer:

---

## Task 3: Implement AXI Predictor

### Requirement:
Create a simple memory model within the scoreboard to predict AXI read results based on previous AXI writes.

### Your Solution:

```systemverilog
class memory_model;
  bit [31:0] mem [bit[31:0]];

  function void write_data(bit [31:0] addr, bit [31:0] data);
    // YOUR CODE HERE
  endfunction

  function bit [31:0] read_data(bit [31:0] addr);
    // YOUR CODE HERE
  endfunction
endclass
```

---

## Verification Questions:

### 1. **Draw the TLM connection from Agent to Scoreboard in the Environment:**

```
AGENT               ENVIRONMENT          SCOREBOARD
   |                     |                  |
   |                     |                  |
   |                     |                  |
```

### 2. **Why is it important to have separate Expected and Actual data streams?**
- Your reasoning:

---

## Challenge:

Implement a scoreboard that tracks and reports on out-of-order AXI transactions using transaction IDs.

```systemverilog
// Your implementation outline:




```
