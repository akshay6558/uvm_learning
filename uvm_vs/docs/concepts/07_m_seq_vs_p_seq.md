# 07. m_sequencer vs p_sequencer

When a sequence runs on a sequencer, it needs a handle to that sequencer to communicate with the driver.

## What is `m_sequencer`?
`m_sequencer` is a built-in variable inside `uvm_sequence_base` (the base class of all sequences).
- **Type:** `uvm_sequencer_base` (A generic, base sequencer type).
- **Problem:** Because it's a generic base class, it doesn't know about custom variables or configuration objects you might have added to your specific sequencer (e.g., `axi_sequencer`).

## What is `p_sequencer`?
`p_sequencer` is a type-cast version of `m_sequencer`.
- **Type:** Your specific sequencer class (e.g., `axi_sequencer`).
- **Solution:** It gives your sequence access to properties and methods specific to *your* sequencer.

```mermaid
graph TD
    Seq[My Sequence] -->|Runs on| SeqR[My Custom Sequencer]
    SeqR -->|Contains| Cfg[Configuration Object]
    Seq -.->|m_sequencer: Base type, cannot see Cfg| Base[uvm_sequencer_base]
    Seq -.->|p_sequencer: Casted type, CAN see Cfg| SeqR
```

## How to use `p_sequencer`
Use the macro `` `uvm_declare_p_sequencer(SEQUENCER_TYPE) `` inside your sequence definition.

```systemverilog
class my_sequence extends uvm_sequence #(my_item);
  `uvm_object_utils(my_sequence)

  // Magic macro creates p_sequencer and casts m_sequencer to it
  `uvm_declare_p_sequencer(my_custom_sequencer)

  task body();
    // Now we can access specific things inside our custom sequencer
    int config_val = p_sequencer.my_special_config.value;
  endtask
endclass
```
