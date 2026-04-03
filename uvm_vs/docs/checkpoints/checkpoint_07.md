# Checkpoint 07: Monitors & TLM Communication

**Instructions:** Answer the following questions based on the concepts learned in Phase 3. Provide code snippets where asked.

---

### Question 1
Explain the primary purpose of a `uvm_monitor`. Does it drive signals onto the bus?

**Your Answer:**
[Write your answer here]

---

### Question 2
What is the difference between an Active Agent and a Passive Agent? Which components does each contain?

**Your Answer:**
[Write your answer here]

---

### Question 3
Fill in the blanks to correctly create a TLM Analysis Port in a monitor's `build_phase`.

```systemverilog
class my_monitor extends uvm_monitor;
  // 1. Declare
  uvm_analysis_port#(my_item) ap;

  function void build_phase(uvm_phase phase);
    // 2. Create
    // [YOUR CODE HERE]
  endfunction
endclass
```

---

### Question 4
Why is an `analysis_port` considered a "broadcast" mechanism? What happens if zero components are connected to an analysis port when `.write()` is called?

**Your Answer:**
[Write your answer here]
