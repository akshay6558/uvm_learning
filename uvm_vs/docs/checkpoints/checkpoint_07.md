# Checkpoint 07: Monitors and Analysis Ports

## Instructions
Answer the following questions to test your understanding of monitors and TLM analysis ports.

## Questions

**Q1: What is the primary difference between how a `uvm_driver` and a `uvm_monitor` interact with the virtual interface?**
**Your Answer:**
[Write your answer here]


**Q2: Why is the `write()` method of a `uvm_analysis_port` implemented as a `function` instead of a `task`?**
**Your Answer:**
[Write your answer here]


**Q3: True or False: If a monitor broadcasts a transaction via its `analysis_port` and no components are connected to it, the simulation will throw a fatal error.**
**Your Answer:**
[Write your answer here]


**Q4: In the monitor's `run_phase`, why is it critical to create a *new* transaction object (`item = my_item::type_id::create("item")`) inside the `forever` loop before broadcasting? What happens if you don't?**
**Your Answer:**
[Write your answer here]
