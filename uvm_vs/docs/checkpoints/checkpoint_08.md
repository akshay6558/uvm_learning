# Checkpoint 08: Scoreboards and TLM Connections

## Instructions
Answer the following questions to test your understanding of scoreboards and TLM communication.

## Questions

**Q1: What is the required name of the function you must implement in a scoreboard when using `uvm_analysis_imp`?**
**Your Answer:**
[Write your answer here]


**Q2: If a scoreboard needs to receive transactions from TWO different monitors (e.g., an AXI Master Monitor and an AXI Slave Monitor), why can't you simply use two `uvm_analysis_imp` ports in the scoreboard?**
**Your Answer:**
[Write your answer here]


**Q3: What is the recommended component to use inside a scoreboard to solve the problem described in Q2?**
**Your Answer:**
[Write your answer here]


**Q4: In the AXI scoreboard we built, we used an associative array (`logic [31:0] memory [logic [31:0]]`). What is the purpose of checking `memory.exists(item.addr)` before reading?**
**Your Answer:**
[Write your answer here]
