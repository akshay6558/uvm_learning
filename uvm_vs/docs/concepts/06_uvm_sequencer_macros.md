# UVM Components: Sequencer Architecture & Macros

## m_sequencer vs p_sequencer

When a sequence runs, it needs to know which sequencer it is running on.

### `m_sequencer`
- A built-in protected property in the base class `uvm_sequence_base`.
- Its type is the base `uvm_sequencer_base`.
- Every sequence has this handle automatically.
- Problem: It is generic. If your custom sequencer has extra properties (e.g., `int max_delay;`), you cannot access `m_sequencer.max_delay` directly.

### `p_sequencer`
- A typed handle to your custom sequencer.
- Generated using the `` `uvm_declare_p_sequencer(SEQUENCER_TYPE) `` macro.
- The macro essentially does a `$cast` from `m_sequencer` to `p_sequencer`.
- Advantage: Allows sequences to safely access properties, configurations, or methods specific to their sequencer.

### Example Usage
```systemverilog
class my_sequence extends uvm_sequence;
  `uvm_declare_p_sequencer(my_custom_sequencer)

  task body();
    int delay = p_sequencer.max_delay; // Typed access!
  endtask
endclass
```
