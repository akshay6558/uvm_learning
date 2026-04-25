# Concept 08: `m_sequencer` vs `p_sequencer`

When a sequence runs on a sequencer, it needs a handle to that sequencer to communicate. UVM handles this automatically, but sometimes you need more control.

## `m_sequencer` (The Base Handle)
Every `uvm_sequence` has a built-in property named `m_sequencer`.
- **Type:** `uvm_sequencer_base`
- **Purpose:** It is the default, generic handle that points to the sequencer executing the sequence.
- **Limitation:** Because it is of type `uvm_sequencer_base`, it **cannot** access any custom properties or resources (like virtual interfaces or config objects) that you might have added to your specific sequencer.

## `p_sequencer` (The Typed Handle)
If your sequence needs to access custom variables inside your sequencer, you must downcast the generic `m_sequencer` into a handle of your specific sequencer type. This is what `p_sequencer` does.

- **Type:** Your specific sequencer class (e.g., `axi_sequencer`).
- **How to use it:** Use the `uvm_declare_p_sequencer` macro.

### Example Sequence Diagram

```mermaid
sequenceDiagram
    participant Seq as my_sequence
    participant m_seq as m_sequencer (base)
    participant p_seq as p_sequencer (axi_sequencer)

    Seq->>m_seq: start()
    Note over Seq,m_seq: UVM assigns m_sequencer handle automatically
    Seq->>p_seq: Macro casts m_sequencer -> p_sequencer
    Seq->>p_seq: p_sequencer.custom_config_var
    Note over Seq,p_seq: Sequence can now access sequencer resources
```

### Implementation

```systemverilog
class my_sequence extends uvm_sequence #(my_txn);
  `uvm_object_utils(my_sequence)

  // 1. Declare the p_sequencer of type my_sequencer
  `uvm_declare_p_sequencer(my_sequencer)

  task body();
    // 2. Now we can access properties inside my_sequencer!
    int delay = p_sequencer.custom_delay;

    `uvm_info("SEQ", $sformatf("Got delay %0d from p_sequencer", delay), UVM_LOW)
  endtask
endclass
```

### When to use `p_sequencer`?
Use it when your sequence needs information that only exists in the component hierarchy (like a virtual interface for interrupt polling, or a configuration object stored in the sequencer). If you just need to generate transactions, `m_sequencer` is sufficient.