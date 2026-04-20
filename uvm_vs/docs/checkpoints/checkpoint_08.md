# Checkpoint 08: UVM Architecture Fundamentals

## Objective
Assess your understanding of the UVM component hierarchy, phase execution, and advanced handles.

## Questions

### Q1: Config DB Mechanics
What happens if you call `uvm_config_db::get(...)` in a component, but no corresponding `uvm_config_db::set(...)` was ever called for that specific path and field name? How should you handle this?

**Your Answer:**
[Write your answer here]

---

### Q2: Component vs Object
You are building a testbench and need to create a coverage collector. Should this collector extend from `uvm_component` or `uvm_object`? Why?

**Your Answer:**
[Write your answer here]

---

### Q3: Phase Execution
Is it possible for the `run_phase` of an Agent to execute before the `build_phase` of its parent Environment? Explain why or why not based on UVM phase execution rules.

**Your Answer:**
[Write your answer here]

---

### Q4: Sequencer Casting
Why does UVM provide the `m_sequencer` handle by default instead of automatically providing a typed handle to your custom sequencer?

**Your Answer:**
[Write your answer here]
