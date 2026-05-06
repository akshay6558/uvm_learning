# Concept: Sequencer Architecture (m_sequencer vs p_sequencer)

## What is m_sequencer?
Every `uvm_sequence` has an internal, default handle called `m_sequencer` of type `uvm_sequencer_base`. When you call `seq.start(my_seqr)`, `m_sequencer` is assigned to point to `my_seqr`.

## What is p_sequencer?
If your sequence needs to access variables or configuration stored *specifically inside* your custom sequencer class (e.g., `axi_sequencer`), `m_sequencer` won't work directly because it is of the generic base type (polymorphism limitations).

`p_sequencer` is a strongly-typed handle created by the `uvm_declare_p_sequencer` macro. It casts `m_sequencer` to your specific sequencer type.

### Visual Architecture

```mermaid
classDiagram
    uvm_sequencer_base <|-- axi_sequencer
    class uvm_sequencer_base{
        +start_item()
    }
    class axi_sequencer{
        +virtual axi_if vif
        +int slave_id
    }

    class uvm_sequence{
        +uvm_sequencer_base m_sequencer
    }

    class my_axi_seq{
        +axi_sequencer p_sequencer
        +body()
    }
    uvm_sequence <|-- my_axi_seq
```

## How to Use It
```systemverilog
class my_axi_seq extends uvm_sequence#(axi_item);
  `uvm_object_utils(my_axi_seq)

  // Creates p_sequencer handle of type axi_sequencer
  `uvm_declare_p_sequencer(axi_sequencer)

  task body();
    // Now you can access custom sequencer variables!
    if (p_sequencer.slave_id == 1) begin
      // ...
    end
  endtask
endclass
```
