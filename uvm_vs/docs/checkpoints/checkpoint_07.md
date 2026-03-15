# Checkpoint 07: Scoreboards and TLM

**Instructions:** Answer the following questions based on your understanding of UVM scoreboards and Transaction-Level Modeling.

---

### Question 1: TLM Connections
In UVM, what type of port does a monitor use to send transactions out, and what type of port/export does a scoreboard use to receive them?

**Your Answer:**
[Type your answer here]

---

### Question 2: `uvm_tlm_analysis_fifo` vs `uvm_analysis_export`
Why might you choose to instantiate a `uvm_tlm_analysis_fifo` in your scoreboard instead of just using a basic `uvm_analysis_export` and a `write()` function?

**Your Answer:**
[Type your answer here]

---

### Question 3: Reference Model Data Structures
If you are building a scoreboard to verify a basic RAM (Random Access Memory), what SystemVerilog data structure is most commonly used to represent the "Golden Model" (the reference memory)? Why?

**Your Answer:**
[Type your answer here]

---

### Question 4: Scoreboard Comparison Logic
In an AXI system, a scoreboard receives a transaction indicating a WRITE occurred to address `32'h1000` with data `32'hDEADBEEF`. What action should the scoreboard take upon receiving this transaction? What should it do later if it receives a READ transaction to address `32'h1000`?

**Your Answer:**
[Type your answer here]
