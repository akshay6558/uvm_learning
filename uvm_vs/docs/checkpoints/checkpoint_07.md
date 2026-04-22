# Checkpoint 07: Scoreboards and TLM Analysis Ports

## Instructions
Answer the following questions to test your understanding of UVM Scoreboards, TLM Analysis Ports, and `uvm_tlm_analysis_fifo`. Write your answers in the space provided.

---

### Question 1: TLM Analysis Ports
What is the primary difference between a `uvm_analysis_port` and a `uvm_analysis_imp`? Which component typically instantiates each?

**Your Answer:**
[Write your answer here]

---

### Question 2: The `write()` Function
When a monitor calls `ap.write(trans)`, what exactly happens in the scoreboard that is connected to it?

**Your Answer:**
[Write your answer here]

---

### Question 3: Multi-Imp Scoreboards
Why do we need macros like ``uvm_analysis_imp_decl` when building a scoreboard that receives transactions from multiple monitors?

**Your Answer:**
[Write your answer here]

---

### Question 4: TLM FIFOs
What role does `uvm_tlm_analysis_fifo` play in a scoreboard? Why not just process the transactions directly inside the `write()` function?

**Your Answer:**
[Write your answer here]

---

### Question 5: Code Analysis
Look at the following pseudo-code for a scoreboard's run_phase:
```systemverilog
task run_phase(uvm_phase phase);
  forever begin
    master_fifo.get(m_item);
    slave_fifo.get(s_item);
    // ... comparison logic ...
  end
endtask
```
If 5 transactions arrive from the master monitor, but only 3 arrive from the slave monitor, what will happen in this `run_phase`?

**Your Answer:**
[Write your answer here]
