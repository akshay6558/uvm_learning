# Checkpoint 8 Solutions: Sequencers and Virtual Sequences

## Task 1: `m_sequencer` vs `p_sequencer`

### Question 1: What is `m_sequencer`?
**Answer:** `m_sequencer` is a built-in variable inside every `uvm_sequence`. It is automatically populated when the sequence is started using `.start(sequencer)`. Its type is the base class `uvm_sequencer_base`.

### Question 2: Why do we need `p_sequencer`?
**Answer:** Because `m_sequencer` is of type `uvm_sequencer_base`, it only knows about standard UVM sequencer properties. If you add custom variables or methods to your specific sequencer (like a configuration handle or a specific flag), you cannot access them through `m_sequencer` due to polymorphism rules. The `uvm_declare_p_sequencer` macro creates a variable `p_sequencer` that is automatically cast to your specific sequencer type, allowing access to those custom properties.

### Question 3: Spot the Bug
**Answer:** It will NOT compile. `m_sequencer` does not have a member named `custom_flag`. You must use `p_sequencer` to access custom members of the sequencer.

---

## Task 2: Implementing `p_sequencer`

### Question 4: Fix the Code

**Correct Code:**
```systemverilog
class my_seq extends uvm_sequence#(my_item);
  `uvm_object_utils(my_seq)

  // SOLUTION: Add the macro
  `uvm_declare_p_sequencer(my_custom_sequencer)

  task body();
    // SOLUTION: Use p_sequencer instead of m_sequencer
    if(p_sequencer.custom_flag == 1) begin
      `uvm_info("SEQ", "Flag is set", UVM_LOW)
    end
  endtask
endclass
```
