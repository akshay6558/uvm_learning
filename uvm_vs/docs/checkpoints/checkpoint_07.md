# Checkpoint 07: Analysis Ports

*Test your knowledge of TLM Analysis Ports. Answer the questions below, then check your answers in `checkpoint_07_SOLUTIONS.md`.*

---

### Question 1: Blocking vs. Non-blocking
Is the `write()` method of a `uvm_analysis_port` blocking or non-blocking? Why is this important for a monitor component?

**Your Answer:**
[Write your answer here]

---

### Question 2: Multiple Listeners
If an analysis port is connected to three different analysis exports (e.g., a scoreboard, a subscriber, and a coverage collector), what happens when the port calls `write(tr)`? In what order are the components notified?

**Your Answer:**
[Write your answer here]

---

### Question 3: Connection Requirements
What happens if a monitor calls `ap.write(tr)` but the analysis port `ap` is NOT connected to any exports? Will it cause a UVM error or simulation crash?

**Your Answer:**
[Write your answer here]

---

### Question 4: The `uvm_analysis_imp_decl` Macro
Why do we need the `uvm_analysis_imp_decl` macro when a single scoreboard needs to connect to multiple monitors?

**Your Answer:**
[Write your answer here]

---

### Question 5: Code Implementation (Analysis Port)
Write the SystemVerilog code to declare and instantiate a `uvm_analysis_port` named `item_collected_port` that broadcasts transactions of type `axi_item` inside a monitor class.

**Your Answer:**
```systemverilog
// Write your code here
```
