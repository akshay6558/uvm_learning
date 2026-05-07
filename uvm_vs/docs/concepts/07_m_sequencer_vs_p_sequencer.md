# Concept 7: Sequencers & Virtual Sequences (m_sequencer vs p_sequencer)

As testbenches grow to include multiple agents (e.g., an AXI Master and an AXI Slave, or two different interfaces), coordinating traffic between them becomes necessary. This is where Virtual Sequences and Virtual Sequencers are used.

## 1. The Sequencer
A standard `uvm_sequencer` acts as an arbiter between sequences and a driver. It does very little actual work; it simply manages the queue of `uvm_sequence_item` requests waiting to be driven.

## 2. Virtual Sequences
A Virtual Sequence is a sequence that controls *other* sequences. It does not generate items for a driver itself. Instead, it starts sub-sequences on various specific sequencers.

```systemverilog
class my_vseq extends uvm_sequence;
  // Handles to the target sequencers
  axi_sequencer axi_seqr;
  i2c_sequencer i2c_seqr;

  task body();
    axi_seq a_seq = axi_seq::type_id::create("a_seq");
    i2c_seq i_seq = i2c_seq::type_id::create("i_seq");

    // Start sequence A on the AXI sequencer
    a_seq.start(axi_seqr);
    // Start sequence I on the I2C sequencer
    i_seq.start(i2c_seqr);
  endtask
endclass
```

## 3. m_sequencer vs p_sequencer

When a sequence runs, it operates "on" a sequencer. UVM provides a built-in handle inside every sequence called `m_sequencer` (Master Sequencer) which points to the sequencer it is currently running on.

### The Problem:
`m_sequencer` is of type `uvm_sequencer_base` (a generic base class). If your specific sequencer has custom properties (like handles to sub-sequencers in a Virtual Sequencer), you cannot access them through the generic `m_sequencer` handle.

### The Solution: `p_sequencer`
`p_sequencer` is a type-casted version of `m_sequencer`. It allows the sequence to access the specific, customized fields of the sequencer it is running on.

You create `p_sequencer` using a macro: `` `uvm_declare_p_sequencer(MY_SEQUENCER_TYPE) ``

### How Virtual Sequencers Use This:
1. You create a `virtual_sequencer` component that contains handles to the `axi_seqr` and `i2c_seqr`.
2. You declare the `p_sequencer` macro in your virtual sequence.
3. Your virtual sequence can now access `p_sequencer.axi_seqr` to start sub-sequences.

```systemverilog
// The Virtual Sequencer (Component)
class my_vseqr extends uvm_sequencer;
  axi_sequencer axi_sqr;
  i2c_sequencer i2c_sqr;
endclass

// The Virtual Sequence (Object)
class my_vseq extends uvm_sequence;
  // This macro creates the p_sequencer variable and casts m_sequencer to it
  `uvm_declare_p_sequencer(my_vseqr)

  task body();
    axi_seq a_seq = axi_seq::type_id::create("a_seq");

    // Start it using the handle found inside our p_sequencer!
    a_seq.start(p_sequencer.axi_sqr);
  endtask
endclass
```
