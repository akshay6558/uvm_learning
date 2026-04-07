# Phase 3: UVM Components Concepts

This document explains key UVM components and mechanics: the configuration database, monitors, and the sequencer hierarchy.

## 1. UVM Config DB (`uvm_config_db`)

The `uvm_config_db` is a type-safe resource database used to pass data between testbench components without needing to hardcode hierarchical paths. It is essentially a global lookup table.

### Typical Use Cases
*   Passing Virtual Interfaces from the static testbench (`top.sv`) to the dynamic UVM environment.
*   Passing configuration objects (e.g., `axi_env_config`) from the Test to the Environment and Agents.

### Syntax
*   **Set (Write)**: `uvm_config_db#(type)::set(context, inst_name, field_name, value);`
*   **Get (Read)**: `uvm_config_db#(type)::get(context, inst_name, field_name, value);`

```mermaid
flowchart TD
    TB_TOP(top.sv) -->|set virtual interface| DB[(uvm_config_db)]
    TEST(Base Test) -->|set config object| DB
    DB -->|get config object| ENV(Environment)
    DB -->|get virtual interface| DRV(Driver / Monitor)
```

## 2. Monitors

A `uvm_monitor` is a passive component. Its sole job is to observe pin-level activity on the virtual interface and translate it back into transaction-level objects (TLM) to be broadcast to scoreboards or coverage collectors.

### Rules for Monitors
*   **Never Drive**: A monitor must never assert signals on the bus. It only samples.
*   **Always Running**: Usually implemented with an infinite `forever` loop inside the `run_phase`.
*   **Broadcast**: Once a transaction is fully observed, it uses an analysis port (e.g., `uvm_analysis_port`) to `write()` the transaction to subscribers.

```mermaid
sequenceDiagram
    participant BUS as AXI Bus Interface
    participant MON as AXI Monitor
    participant AP as Analysis Port
    participant SB as Scoreboard

    loop Every Clock
        MON->>BUS: Sample Valid/Ready
        opt Handshake Detected
            MON->>MON: Capture Addr/Data into seq_item
            MON->>AP: ap.write(seq_item)
            AP->>SB: Receive Transaction
        end
    end
```

## 3. Sequencer: `m_sequencer` vs `p_sequencer`

A Sequence is an object, not a component. It runs *on* a Sequencer component.

*   **`m_sequencer`**: When a sequence is started, it is given a handle to the sequencer it is running on. In the base `uvm_sequence` class, this generic handle is named `m_sequencer`, and its type is the base `uvm_sequencer_base`.
*   **The Problem**: Because `m_sequencer` is a base type, the sequence cannot access custom properties (like config objects or specific sub-sequencers) that might exist in your custom sequencer (e.g., `axi_sequencer`).
*   **`p_sequencer`**: This is a strongly-typed handle to the sequencer. You use the `uvm_declare_p_sequencer(YOUR_SEQUENCER_TYPE)` macro inside your sequence. This macro automatically `$cast`s `m_sequencer` to your specific sequencer type and assigns it to a variable named `p_sequencer`.

### Why is this important?
Virtual sequences (Phase 2) heavily rely on `p_sequencer`. A virtual sequence runs on a virtual sequencer. The virtual sequencer contains handles to the physical sequencers (master, slave). The virtual sequence uses `p_sequencer.master_seqr` to start its sub-sequences.

```mermaid
classDiagram
    class uvm_sequence_base {
        +uvm_sequencer_base m_sequencer
    }

    class axi_virtual_sequence {
        +axi_virtual_sequencer p_sequencer
        +body()
    }

    class axi_virtual_sequencer {
        +axi_sequencer master_seqr
        +axi_slave_sequencer slave_seqr
    }

    uvm_sequence_base <|-- axi_virtual_sequence
    axi_virtual_sequence ..> axi_virtual_sequencer : "Uses p_sequencer macro"
```
