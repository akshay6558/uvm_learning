# Concept: Sequencers, m_sequencer, p_sequencer, and Virtual Sequences

## The `m_sequencer` vs `p_sequencer`

When a sequence runs on a sequencer, it needs a way to communicate with it or access its properties (like configuration handles stored on the sequencer).

- **`m_sequencer`**: This is a default, built-in property inside `uvm_sequence`. It is of type `uvm_sequencer_base`. Because it's the base type, you cannot directly access custom variables you added to your specific sequencer.
- **`p_sequencer`**: This is a typed handle to your specific sequencer. You declare it in your sequence using the macro `uvm_declare_p_sequencer(my_custom_sequencer)`. Under the hood, this macro creates `p_sequencer` and casts `m_sequencer` into it.

```systemverilog
class my_sequence extends uvm_sequence#(my_item);
  `uvm_object_utils(my_sequence)
  `uvm_declare_p_sequencer(my_custom_sequencer) // Magic macro!

  task body();
    // Now you can access custom properties on the sequencer!
    int delay = p_sequencer.custom_delay_cfg;
  endtask
endclass
```

## Virtual Sequences and Virtual Sequencers

In an SoC environment, you have multiple interfaces (e.g., AXI, APB, I2C). A standard sequence only runs on ONE sequencer. A **Virtual Sequence** coordinates multiple sequences running on multiple different sequencers.

### Sequence Diagram of a Virtual Sequence

```mermaid
sequenceDiagram
    participant VS as Virtual Sequence
    participant AXI_SQR as AXI Sequencer
    participant APB_SQR as APB Sequencer

    VS->>AXI_SQR: start(axi_init_seq)
    Note over VS, AXI_SQR: Wait for AXI init to finish
    VS->>APB_SQR: start(apb_config_seq)
    Note over VS, APB_SQR: Now start parallel traffic
    par Parallel Execution
        VS->>AXI_SQR: start(axi_traffic_seq)
        VS->>APB_SQR: start(apb_traffic_seq)
    end
```

### Implementing Virtual Sequences
A virtual sequence usually runs on a "Virtual Sequencer" (which holds handles to the physical sequencers) or it runs on `null` and is directly passed the sequencer handles from the test.

```systemverilog
class v_seq extends uvm_sequence;
  axi_sequencer axi_sqr;
  apb_sequencer apb_sqr;

  task body();
    axi_seq a_seq = axi_seq::type_id::create("a_seq");
    apb_seq b_seq = apb_seq::type_id::create("b_seq");

    // Start on different physical sequencers
    a_seq.start(axi_sqr);
    b_seq.start(apb_sqr);
  endtask
endclass
```
