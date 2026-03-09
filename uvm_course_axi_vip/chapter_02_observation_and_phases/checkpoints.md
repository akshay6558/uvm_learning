# Chapter 2 Checkpoints: Observation & Phases

## Questions

### Q1: The Monitor's Role
What is the primary role of a Monitor in a UVM Agent? How does it differ from a Driver, and why doesn't the Driver just broadcast the data directly to the Scoreboard?

Your Answer:
[Write answer here]

---

### Q2: Active vs Passive Agents
Explain the difference between an Active Agent and a Passive Agent. When would you use a Passive Agent in a testbench?

Your Answer:
[Write answer here]

---

### Q3: End of Simulation (Objections)
If you start a long-running sequence in the `run_phase` without using objections, what will happen to the simulation? Why is the UVM objection mechanism considered superior to standard SystemVerilog `#delay` approaches for ending tests?

Your Answer:
[Write answer here]

---

### Q4: Drain Time
What is "drain time" in UVM, and why is it essential for verifying protocols like AXI? What could happen if you don't use it?

Your Answer:
[Write answer here]

---

### Q5: Post-Run Phases
What happens during the `extract_phase` and `check_phase` in UVM? Can time advance during these phases?

Your Answer:
[Write answer here]