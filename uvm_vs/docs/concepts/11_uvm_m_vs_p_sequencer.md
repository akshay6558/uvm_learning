# Concept 11: m_sequencer vs p_sequencer

When writing a sequence in UVM, you often need to access properties or resources that exist on the sequencer the sequence is currently running on. UVM provides handles to achieve this, but understanding the difference between `m_sequencer` and `p_sequencer` is a common stumbling block.

## The Problem

A `uvm_sequence` is generic. It can run on *any* standard `uvm_sequencer`. Because of this, the sequence inherently only knows about the base UVM sequencer class.

What if you created a custom sequencer (`my_custom_sequencer`) that holds a handle to an interrupt virtual interface, and your sequence needs to read that interrupt?

## `m_sequencer` (The Base Handle)

*   `m_sequencer` is a built-in property of every `uvm_sequence`.
*   It is of type `uvm_sequencer_base`.
*   It automatically points to the sequencer on which the sequence was started (via `seq.start(sqr)`).
*   **Limitation:** Because its type is `uvm_sequencer_base`, you **cannot** use it to access custom properties added to your specific sequencer.

## `p_sequencer` (The Typed Handle)

*   `p_sequencer` is a user-declared handle of your *custom* sequencer type.
*   You declare it using the macro `uvm_declare_p_sequencer(CUSTOM_SEQUENCER_TYPE)`.
*   Behind the scenes, this macro creates a handle named `p_sequencer` and uses `$cast` to safely cast the generic `m_sequencer` handle to your custom type.
*   **Benefit:** You can now use `p_sequencer.my_custom_property` directly inside your sequence's `body()` task.

## Visualization

```mermaid
classDiagram
    class uvm_sequencer_base {
        ... base uvm properties ...
    }
    class axi_sequencer {
        +virtual axi_if vif
        +int custom_config
    }
    uvm_sequencer_base <|-- axi_sequencer : extends

    class uvm_sequence {
        +uvm_sequencer_base m_sequencer
        +task body()
    }
    class my_axi_seq {
        +axi_sequencer p_sequencer
    }
    uvm_sequence <|-- my_axi_seq : extends

    my_axi_seq ..> axi_sequencer : p_sequencer (casted from m_sequencer)
```

## Usage Example

```systemverilog
// 1. Define custom sequencer
class my_sequencer extends uvm_sequencer#(my_transaction);
  `uvm_component_utils(my_sequencer)
  virtual intr_if intr_vif; // Custom resource!
  // ...
endclass

// 2. Define sequence
class my_sequence extends uvm_sequence#(my_transaction);
  `uvm_object_utils(my_sequence)

  // 3. Declare p_sequencer
  `uvm_declare_p_sequencer(my_sequencer)

  task body();
    // 4. Access custom resource via p_sequencer
    if (p_sequencer.intr_vif.irq == 1) begin
      `uvm_info("SEQ", "Interrupt detected!", UVM_LOW)
    end
  endtask
endclass
```
