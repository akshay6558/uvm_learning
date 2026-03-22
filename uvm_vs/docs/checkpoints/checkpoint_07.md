# Checkpoint 07: SystemVerilog & UVM Basics

**Phase:** Phase 0 (SV & UVM Basics)
**Topic:** OOP, Data Structures, Copying, Coverage, UVM Config & Components

---

## Part 1: SystemVerilog Basics

### Q1: OOP Concepts
Explain the difference between Inheritance and Polymorphism. Give a brief example of how Polymorphism is used in UVM (think `uvm_component` or `uvm_sequence`).

**Your Answer:**
[Write your answer here]

### Q2: Deep vs. Shallow Copy
Look at the following pseudo-code:
```systemverilog
class B; int val; endclass
class A; B b_inst; endclass
A a1 = new(); A a2;
```
If you perform `a2 = new a1;` and then change `a2.b_inst.val`, what happens to `a1.b_inst.val`? Why? How do you fix it to make them independent?

**Your Answer:**
[Write your answer here]

### Q3: Data Structures
If you need to model a sparse 4GB memory, which SystemVerilog data structure should you use and why?

**Your Answer:**
[Write your answer here]

---

## Part 2: Assertions & Coverage

### Q4: Concurrent Assertions
What does the `|=>` operator do in a concurrent assertion property compared to `|->`?

**Your Answer:**
[Write your answer here]

### Q5: Coverage Types
Explain the difference between a Coverpoint and a Cross in Functional Coverage.

**Your Answer:**
[Write your answer here]

---

## Part 3: UVM Architecture

### Q6: UVM Config DB
Write the syntax to `set` a virtual interface named `vif` of type `virtual my_interface` into the `uvm_config_db` for all components under `"*"`.

**Your Answer:**
[Write your answer here]

### Q7: Monitors vs Drivers
Why does a Monitor use an Analysis Port while a Driver uses a Sequence Item Port?

**Your Answer:**
[Write your answer here]

### Q8: m_sequencer vs p_sequencer
Why do we need `p_sequencer` in a sequence if `m_sequencer` already exists?

**Your Answer:**
[Write your answer here]
