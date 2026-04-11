# Checkpoint 7: Monitors and Scoreboards

**Goal:** Test your understanding of passive UVM components and analysis ports.

## Question 1: Monitor vs Driver
Explain in your own words the fundamental difference between a `uvm_driver` and a `uvm_monitor`. Why do we need both?

*Your Answer:*
(Write your answer here)

## Question 2: Analysis Ports
In the `axi_monitor.sv` file, you created a `uvm_analysis_port`.
1. What does the `write()` method of the analysis port do?
2. Does the monitor know who is receiving the transaction? Why is this important?

*Your Answer:*
(Write your answer here)

## Question 3: Scoreboard implementation
In your `axi_scoreboard.sv`, you declared an `uvm_analysis_imp`.
What is the relationship between the `uvm_analysis_imp` and the `write()` function you implemented in the scoreboard class?

*Your Answer:*
(Write your answer here)

## Question 4: The Golden Model
In the scoreboard, we used an associative array `bit [31:0] expected_mem [bit[31:0]];`.
Why is an associative array a good choice for simulating AXI memory behavior in a scoreboard, as opposed to a fixed-size array or queue?

*Your Answer:*
(Write your answer here)

---
*Once completed, check your answers against `checkpoint_07_SOLUTIONS.md`.*
