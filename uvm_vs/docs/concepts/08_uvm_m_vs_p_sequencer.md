# Sequencer Architecture: `m_sequencer` vs `p_sequencer`

When a sequence runs, it runs *on* a sequencer. The sequence needs a handle to that sequencer to communicate with the driver and sometimes to access configurations stored in the agent or environment.

## 1. The Default `m_sequencer`

By default, every `uvm_sequence` has a built-in property named `m_sequencer`.
- **Type:** `uvm_sequencer_base` (the absolute generic base class for sequencers).
- **Setup:** Automatically populated when you call `seq.start(my_sequencer)`.

Because `m_sequencer` is of the generic base type, it knows *nothing* about your specific protocol, your specific agent, or any configurations you added to your custom sequencer.

## 2. The Need for `p_sequencer`

Often, a sequence needs to access specific things that exist only in your custom sequencer (e.g., a handle to an AXI configuration object, or a virtual interface).

Because `m_sequencer` is just a base class handle, you cannot do `m_sequencer.my_axi_config`. You need a handle of the **specific derived type** of your sequencer. This specific handle is conventionally named `p_sequencer` (Physical Sequencer).

```mermaid
graph TD
    Seq[uvm_sequence] -->|Generic Base Handle| M[m_sequencer : uvm_sequencer_base]
    Seq -->|Cast via Macro| P[p_sequencer : my_axi_sequencer]
    P -->|Access| Cfg[axi_config object]
```

## 3. `uvm_declare_p_sequencer`

UVM provides a macro to automate the creation and casting of `p_sequencer`.

```systemverilog
class my_axi_seq extends uvm_sequence#(axi_transaction);

  // 1. Declare the p_sequencer handle and type
  `uvm_declare_p_sequencer(my_axi_sequencer)

  task body();
    // 2. Now you can use p_sequencer to access custom properties!
    int delay = p_sequencer.axi_cfg.inter_packet_delay;

    // ... generate transactions ...
  endtask
endclass
```

**What the macro does behind the scenes:**
1. Declares: `my_axi_sequencer p_sequencer;`
2. Overrides a built-in function to dynamically `$cast(p_sequencer, m_sequencer);`
