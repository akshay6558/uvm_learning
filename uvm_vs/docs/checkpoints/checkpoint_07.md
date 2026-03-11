# Checkpoint 07: Scoreboards and TLM

**Instructions:**
Answer the following questions based on your understanding of UVM Scoreboards and TLM ports.

---

### Question 1: TLM Port Types
Explain the difference between a `uvm_analysis_port` and a `uvm_analysis_imp`. Which component typically instantiates which?

**Your Answer:**
[Write your answer here]


### Question 2: The Multiple Port Problem
Why do scoreboards often use `uvm_tlm_analysis_fifo` instead of directly implementing `uvm_analysis_imp`? What problem does the FIFO solve?

**Your Answer:**
[Write your answer here]


### Question 3: Scoreboard Data Flow
In the `axi_scoreboard.sv` exercise, why do we store the Write data in a `memory_model` associative array? What happens if a Read transaction comes in before any Write transaction has occurred at that address?

**Your Answer:**
[Write your answer here]


### Question 4: Code Implementation
Write a small code snippet showing how you would connect a monitor's `item_collected_port` (an analysis port) to a scoreboard's `m_master_fifo.analysis_export` inside an environment's `connect_phase`. Assume the monitor is instantiated as `m_agent.m_monitor` and scoreboard as `m_scoreboard`.

**Your Answer:**
```systemverilog
// Write your code snippet here
```