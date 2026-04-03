# Checkpoint 08: Scoreboard Design

**Instructions:** Answer the following questions based on the concepts learned in Phase 3. Provide code snippets where asked.

---

### Question 1
What is the primary function of a `uvm_scoreboard`?

**Your Answer:**
[Write your answer here]

---

### Question 2
If your testbench needs to receive transactions from two different monitors into a single scoreboard, why must you use macros like `` `uvm_analysis_imp_decl(_expected) ``?

**Your Answer:**
[Write your answer here]

---

### Question 3
In a scenario where a DUT processes transactions strictly in the order they were received (FIFO behavior), which data structure is best suited for storing expected transactions in the scoreboard?

**Your Answer:**
[Write your answer here]

---

### Question 4
In an AXI system, a master might send Write Address A, then Write Address B, but the responses might come back as Response B, then Response A (out-of-order).
Which data structure should the scoreboard use to handle this, and what should be the key?

**Your Answer:**
[Write your answer here]
