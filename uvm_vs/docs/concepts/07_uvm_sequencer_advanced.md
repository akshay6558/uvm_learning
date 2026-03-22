# Concept 7: Advanced Sequencers & Virtual Sequences

As testbenches grow, you often need to coordinate multiple sequencers or access specific testbench resources from within a sequence. This is where `m_sequencer`, `p_sequencer`, and Virtual Sequences come into play.

## `m_sequencer` vs `p_sequencer`

When a sequence starts on a sequencer, it needs a handle to that sequencer to communicate.

### `m_sequencer` (Generic Sequencer Handle)
- **What it is:** A built-in, generic `uvm_sequencer_base` handle present in every `uvm_sequence`.
- **Purpose:** Used internally by UVM for basic sequence-sequencer communication (like `start_item()`, `finish_item()`).
- **Limitation:** Because it's a generic base class handle, it *cannot* directly access custom properties or methods you added to your specific sequencer class (e.g., configuration objects, virtual interfaces).

### `p_sequencer` (Specific Sequencer Handle)
- **What it is:** A typed handle to your specific sequencer class (e.g., `axi_sequencer`).
- **Purpose:** Allows the sequence to access custom properties/methods of the sequencer it's running on.
- **How to use:** You must declare it using the `uvm_declare_p_sequencer` macro.

```systemverilog
// 1. Your Custom Sequencer
class axi_sequencer extends uvm_sequencer#(axi_item);
  `uvm_component_utils(axi_sequencer)
  axi_config cfg; // Custom property you want the sequence to access
  // ...
endclass

// 2. Your Sequence
class my_sequence extends uvm_sequence#(axi_item);
  `uvm_object_utils(my_sequence)

  // Declares p_sequencer of type axi_sequencer
  `uvm_declare_p_sequencer(axi_sequencer)

  task body();
    // Now you can access p_sequencer.cfg!
    int burst_len = p_sequencer.cfg.max_burst_length;
    // ...
  endtask
endclass
```

```mermaid
graph TD
    Seq(my_sequence) -.->|m_sequencer (Base Class)| S_Base(uvm_sequencer_base)
    Seq -->|p_sequencer (Typed Class)| S_Custom(axi_sequencer)
    S_Custom -->|Inherits| S_Base
    S_Custom --> Cfg(axi_config)
```

## Virtual Sequences

A Virtual Sequence is a sequence that controls and coordinates *multiple* sequencers, often across different interfaces or agents (e.g., coordinating AXI and AHB traffic simultaneously).

### Key Characteristics:
1. **No Data Generation:** It typically doesn't generate transaction items directly (`start_item`/`finish_item`).
2. **Starts Other Sequences:** It instantiates and starts "local" sequences on their respective sequencers.
3. **Doesn't Run on a Specific Interface Sequencer:** It usually runs on a "Virtual Sequencer" (which holds handles to the physical sequencers) or is started with `null` sequencer and passed the physical sequencer handles directly.

```systemverilog
// Virtual Sequence
class my_vseq extends uvm_sequence;
  `uvm_object_utils(my_vseq)

  // Handles to the physical sequencers (assigned from the test)
  axi_sequencer axi_seqr;
  ahb_sequencer ahb_seqr;

  task body();
    axi_write_seq axi_seq = axi_write_seq::type_id::create("axi_seq");
    ahb_read_seq  ahb_seq = ahb_read_seq::type_id::create("ahb_seq");

    // Coordinate traffic!
    fork
      axi_seq.start(axi_seqr); // Run AXI sequence
      ahb_seq.start(ahb_seqr); // Run AHB sequence
    join
  endtask
endclass

// In the Test
class my_test extends uvm_test;
  // ...
  task run_phase(uvm_phase phase);
    my_vseq vseq = my_vseq::type_id::create("vseq");
    // Connect handles
    vseq.axi_seqr = env.axi_agent.sequencer;
    vseq.ahb_seqr = env.ahb_agent.sequencer;

    phase.raise_objection(this);
    vseq.start(null); // Start virtual sequence
    phase.drop_objection(this);
  endtask
endclass
```
