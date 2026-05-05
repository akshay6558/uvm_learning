# Checkpoint 8: Scoreboards

## Task 1: Understanding Scoreboards

### Question 1: What is the main purpose of a scoreboard?
- Your answer:

### Question 2: Why do we use `uvm_analysis_imp_decl` macros when a scoreboard needs to receive transactions from multiple monitors?
- Your answer:

### Question 3: What is the difference between in-order and out-of-order checking? When would you use each?
- Your answer:

---

## Task 2: Implement a Scoreboard

### Instructions:
Complete the `axi_scoreboard.sv` file in the `phase3_scoreboards` directory. Implement an in-order checking mechanism using a FIFO/queue for expected transactions. Follow the `// TODO` comments.

### Your Implementation (Paste the `write_master` and `write_slave` functions here):

```systemverilog
// Paste write_master() here:



// Paste write_slave() here:



```

---

## Task 3: Comparison Logic

### Question 4: Instead of manually comparing every field (e.g., `if (a.data == b.data && a.addr == b.addr)`), how does UVM simplify object comparison?
- Your answer:

### Question 5: What happens if the `write_slave` function is called, but the expected transaction queue is empty? How should your scoreboard handle this?
- Your answer:

---

## Verification Questions

### 1. **Draw the data flow from the monitors to the scoreboard.**

```
Master Monitor        Slave Monitor        Scoreboard
     |                     |                    |
     |                     |                    |
     |                     |                    |
```
