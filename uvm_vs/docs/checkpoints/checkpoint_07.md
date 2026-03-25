# Checkpoint 07: Analysis Components (Monitors, Scoreboards, and Coverage)

Welcome to the Phase 3 checkpoint! This checkpoint tests your understanding of the UVM analysis components, TLM ports, and functional coverage.

## Instructions
Answer the questions below based on your work in Phase 3. After answering, review the `checkpoint_07_SOLUTIONS.md` file to check your work.

---

### Question 1: Monitor Role vs Driver Role
What is the primary difference in how a Monitor interacts with a virtual interface compared to a Driver? Why is this distinction important?

**Your Answer:**
[Write your answer here]

---

### Question 2: TLM Analysis Ports
If a Monitor broadcasts a transaction using `uvm_analysis_port::write()`, but NO components (like scoreboards or coverage collectors) are connected to that port, what happens?
a) The simulation crashes with a Null Pointer Exception.
b) The `write()` function blocks until something connects.
c) The transaction is safely ignored and the simulation continues.
d) UVM reports an error and drops the transaction.

**Your Answer:**
[Write your answer here]

---

### Question 3: Scoreboard Implementation Ports
When connecting multiple monitors to a single scoreboard (e.g., an expected path and an actual path), why must you use macros like `` `uvm_analysis_imp_decl(_actual) `` instead of standard `uvm_analysis_imp`?

**Your Answer:**
[Write your answer here]

---

### Question 4: uvm_subscriber vs uvm_component
What is the primary benefit of inheriting from `uvm_subscriber` instead of a plain `uvm_component` when building a coverage collector?

**Your Answer:**
[Write your answer here]

---

### Question 5: Functional Coverage Triggering
In a UVM coverage component, what specific method is typically called to trigger the sampling of a SystemVerilog `covergroup`? Where is this method usually called from?

**Your Answer:**
[Write your answer here]

---

*Once completed, check your answers in `checkpoint_07_SOLUTIONS.md`!*
