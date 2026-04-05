# Concept 5: m_sequencer vs p_sequencer

When you write a sequence, you often need to access resources (like configuration objects, or handles to other components) that exist in the testbench. But a `uvm_sequence` is just an object—it doesn't have a permanent place in the hierarchy.

How does a sequence know where it is running?

## The generic `m_sequencer`

Every `uvm_sequence` has a built-in variable called `m_sequencer`.
- It is automatically set when you call `seq.start(my_sequencer)`.
- It points to the sequencer the sequence is currently running on.
- **The Catch:** The type of `m_sequencer` is the base class `uvm_sequencer_base`.

Because it's a base class handle, you can't access any custom variables or methods you might have added to your specific sequencer.

## The specific `p_sequencer`

To solve this, UVM provides the `uvm_declare_p_sequencer` macro.

If you use this macro inside your sequence, it automatically creates a variable called `p_sequencer` that is cast to your specific sequencer type.

### Example Scenario

Imagine you stored an error injection configuration inside your custom sequencer.

**The Custom Sequencer:**
```systemverilog
class my_custom_sequencer extends uvm_sequencer#(my_item);
  bit enable_error_injection = 1; // Custom property
  // ...
endclass
```

**The Sequence (WITHOUT p_sequencer - BAD):**
```systemverilog
class my_seq extends uvm_sequence#(my_item);
  task body();
    // ERROR! m_sequencer is uvm_sequencer_base. It doesn't have 'enable_error_injection'
    if (m_sequencer.enable_error_injection) begin
       // ...
    end
  endtask
endclass
```

**The Sequence (WITH p_sequencer - GOOD):**
```systemverilog
class my_seq extends uvm_sequence#(my_item);

  // MAGIC MACRO: Tells UVM that p_sequencer is of type 'my_custom_sequencer'
  `uvm_declare_p_sequencer(my_custom_sequencer)

  task body();
    // SUCCESS! p_sequencer knows about custom properties
    if (p_sequencer.enable_error_injection) begin
       // Inject error
    end
  endtask
endclass
```

## Summary
- `m_sequencer`: Built-in, generic pointer. Good for standard sequence operations.
- `p_sequencer`: Created via macro, specific pointer. Required when you need to access custom fields inside the sequencer running the sequence.
