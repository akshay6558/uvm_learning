# Concept 7: UVM Sequencer Hierarchy & Virtual Sequences

## Understanding the Sequencer

The `uvm_sequencer` acts as a routing mechanism. It manages the queue of transaction requests coming from sequences and passes them one by one to the driver when requested (via the TLM port `seq_item_export`).

### 1. `m_sequencer` vs. `p_sequencer`

When a sequence is started on a sequencer (`my_seq.start(my_seqr);`), UVM needs to track *which* sequencer the sequence is currently running on.

*   `m_sequencer`: A built-in, protected variable inside every `uvm_sequence`. It is a handle to the generic base class `uvm_sequencer_base`. Because it's a generic base handle, you cannot access custom properties (like config objects or specific sub-sequencers) that you might have defined in your custom `axi_sequencer`.
*   `p_sequencer`: A user-defined, specifically typed handle to your custom sequencer.

**Why do we need `p_sequencer`?**
If your custom sequencer (`axi_sequencer`) contains an internal configuration object (`cfg`) that your sequence needs to read (e.g., "how many outstanding transactions are allowed?"), you cannot use `m_sequencer.cfg` because `m_sequencer` doesn't know about `cfg`.

You use the macro `uvm_declare_p_sequencer(axi_sequencer)` inside your sequence. UVM automatically casts `m_sequencer` to `p_sequencer`, giving you full access to `p_sequencer.cfg`.

## Virtual Sequences and Virtual Sequencers

In complex SoCs, a testbench might have an AXI Master agent, an AHB Master agent, and an I2C Slave agent. A single test needs to coordinate traffic across all of them (e.g., "Write data via AXI, then read it back via AHB").

This coordination requires a **Virtual Sequence**.

### Virtual Sequence
A virtual sequence is a sequence that:
1.  Does **not** generate raw sequence items (like `axi_item`).
2.  Does **not** connect directly to a single driver.
3.  Instead, it starts *other* (lower-level) sequences on *other* (lower-level) sequencers.

### How it works

```mermaid
graph TD
    subgraph Virtual Sequence
        direction TB
        V[Virtual Sequence body()] -->|Starts| S1(AXI Write Sequence)
        V -->|Starts| S2(AHB Read Sequence)
    end

    subgraph Testbench Environment
        direction LR
        S1 -->|vseq.axi_seqr| AXI_S[AXI Sequencer] --> AXI_D[AXI Driver]
        S2 -->|vseq.ahb_seqr| AHB_S[AHB Sequencer] --> AHB_D[AHB Driver]
    end

    style Virtual Sequence fill:#eef,stroke:#333,stroke-width:2px
    style V fill:#ddf,stroke:#333
```

**Implementation Pattern:**
1.  The Virtual Sequence contains handles to the target lower-level sequencers.
    ```systemverilog
    class my_vseq extends uvm_sequence;
      axi_sequencer axi_sqr;
      ahb_sequencer ahb_sqr;

      task body();
        axi_write_seq w_seq = axi_write_seq::type_id::create("w_seq");
        ahb_read_seq  r_seq = ahb_read_seq::type_id::create("r_seq");

        // Start lower sequences on specific sequencers
        w_seq.start(axi_sqr);
        r_seq.start(ahb_sqr);
      endtask
    endclass
    ```
2.  The Test (or a Virtual Sequencer component) assigns those handles before starting the virtual sequence.
    ```systemverilog
    // Inside the test
    vseq.axi_sqr = env.axi_agent.sequencer;
    vseq.ahb_sqr = env.ahb_agent.sequencer;
    vseq.start(null); // Virtual seqs don't need a dedicated sequencer!
    ```

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
