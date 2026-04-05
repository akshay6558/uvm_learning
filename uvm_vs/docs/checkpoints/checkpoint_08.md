# Checkpoint 8: Sequencers and Virtual Sequences

## Task 1: `m_sequencer` vs `p_sequencer`

### Question 1: What is `m_sequencer`?
Where does the `m_sequencer` variable come from, and what is its type?

**Your Answer:**

### Question 2: Why do we need `p_sequencer`?
If `m_sequencer` already exists, why do we use the `uvm_declare_p_sequencer` macro?

**Your Answer:**

### Question 3: Spot the Bug

Look at the following code. Will it compile? If not, why?

```systemverilog
class my_seq extends uvm_sequence#(my_item);
  `uvm_object_utils(my_seq)

  task body();
    if(m_sequencer.custom_flag == 1) begin
      `uvm_info("SEQ", "Flag is set", UVM_LOW)
    end
  endtask
endclass
```

**Your Answer:**

---

## Task 2: Implementing `p_sequencer`

### Question 4: Fix the Code
Rewrite the sequence from Question 3 so that it correctly accesses `custom_flag` assuming the custom sequencer is named `my_custom_sequencer`.

**Your Code:**
```systemverilog
class my_seq extends uvm_sequence#(my_item);
  `uvm_object_utils(my_seq)

  // YOUR CODE HERE: Add the macro


  task body();
    // YOUR CODE HERE: Fix the access


  endtask
endclass
```
