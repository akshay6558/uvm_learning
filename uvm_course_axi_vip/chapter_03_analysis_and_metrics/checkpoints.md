# Chapter 3 Checkpoints: Analysis & Metrics

## Questions

### Q1: The Scoreboard's Purpose
In UVM, why do we use a Scoreboard to verify data instead of just putting assertions in the Driver or Monitor? What happens if you have multiple monitors?

Your Answer:
[Write answer here]

---

### Q2: Analysis Ports vs. FIFOs
If an Analysis Port uses a `write()` function which is non-blocking (`void`), how can a Scoreboard process transactions sequentially if it needs to do complex, time-consuming math to calculate expected values? What UVM component helps here?

Your Answer:
[Write answer here]

---

### Q3: Reference Models
What is a Reference Model in a Scoreboard, and how would you implement a simple one for an AXI Slave Memory?

Your Answer:
[Write answer here]

---

### Q4: Code Coverage vs. Functional Coverage
If you achieve 100% Code Coverage (all RTL lines and branches were executed), do you also have 100% Functional Coverage? Explain why or why not with an example.

Your Answer:
[Write answer here]

---

### Q5: Coverage Collection Location
Where should you sample functional coverage in a UVM Testbench? Why shouldn't you sample coverage in the Sequence right after `req.randomize()`?

Your Answer:
[Write answer here]