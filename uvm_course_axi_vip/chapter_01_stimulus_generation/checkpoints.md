# Chapter 1 Checkpoints: Stimulus Generation

## Questions

### Q1: Sequence Lifecycle
Describe the sequence lifecycle in UVM. What happens during `start_item()` vs. `finish_item()`? Why are they separate?

Your Answer:
[Write answer here]

---

### Q2: Virtual Sequences
What makes a "Virtual Sequence" different from a regular `uvm_sequence`? What kind of sequencer does a Virtual Sequence run on?

Your Answer:
[Write answer here]

---

### Q3: Randomization
Why should you prefer using constrained randomization with `dist` to generate a mix of read and write sequences instead of simply writing two separate loops (one for reads, one for writes)?

Your Answer:
[Write answer here]

---

### Q4: Macro usage
Why is it generally recommended to use `start_item()` and `finish_item()` instead of the `uvm_do` macros for generating sequence items?

Your Answer:
[Write answer here]