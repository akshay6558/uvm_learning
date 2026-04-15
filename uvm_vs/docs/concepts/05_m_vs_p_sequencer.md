# Sequencers: m_sequencer vs p_sequencer

In UVM, sequences run on sequencers. Understanding the relationship between the sequence, the sequencer it runs on, and how the sequence accesses information from the testbench is crucial for advanced verification.

## The Architecture

When a sequence is started, it needs a sequencer to execute it and route the generated sequence items to the driver.

```mermaid
graph TD
    subgraph Testbench Environment
        A[Sequencer Object: 'my_seqr']
        B[Driver]
        A <-->|TLM Handshake| B
        C[Config Data] --> A
    end

    subgraph Sequence Execution
        D[Sequence Object]
        D -.->|runs on| A
    end
```

## What is m_sequencer?

`m_sequencer` is a built-in property of every `uvm_sequence_base`.
- It is a handle to the sequencer the sequence is currently running on.
- **The catch:** Its type is `uvm_sequencer_base` (the base class of all sequencers).

Because `m_sequencer` is a base class handle, it **does not know about any custom properties or configurations** you added to your specific sequencer.

## What is p_sequencer?

`p_sequencer` is a strongly-typed handle to your specific sequencer class.
- It allows the sequence to access custom properties, configurations, or handles (like virtual interfaces) stored inside your specific sequencer.
- It is *not* built-in; you must explicitly declare it using a macro.

```mermaid
classDiagram
    class uvm_sequencer_base {
        +start_item()
        +finish_item()
    }
    class axi_sequencer {
        +axi_config cfg
        +virtual axi_if vif
    }
    uvm_sequencer_base <|-- axi_sequencer

    class uvm_sequence {
        +uvm_sequencer_base m_sequencer
    }
    class axi_sequence {
        +axi_sequencer p_sequencer
    }
    uvm_sequence <|-- axi_sequence
```

## How to use p_sequencer

To use `p_sequencer`, you declare the `uvm_declare_p_sequencer(TYPE)` macro inside your sequence.

```systemverilog
class axi_base_seq extends uvm_sequence #(axi_seq_item);
  `uvm_object_utils(axi_base_seq)

  // 1. Declare the p_sequencer macro with your specific sequencer type
  `uvm_declare_p_sequencer(axi_sequencer)

  task body();
    // 2. Now you can access custom properties of your sequencer!
    if (p_sequencer.cfg.has_coverage) begin
      // Do something specific
    end
  endtask
endclass
```

### Under the Hood
When you use the macro, UVM essentially does this in the background:
```systemverilog
axi_sequencer p_sequencer;
$cast(p_sequencer, m_sequencer);
```
It safely casts the generic `m_sequencer` handle to your specific `axi_sequencer` type, granting access to its extended properties.
