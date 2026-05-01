# Concept 2: Sequencer Architecture

The Sequencer acts as the routing mechanism between Sequences (which generate transactions) and Drivers (which consume transactions and pin-wiggle the DUT).

## Core Architecture

```mermaid
graph TD
    subgraph Sequences
        S1[Write Sequence]
        S2[Read Sequence]
    end

    subgraph Sequencer
        Q[Transaction Queue / Arbitration]
    end

    subgraph Driver
        D[get_next_item]
        D2[item_done]
    end

    S1 -- start_item --> Q
    S2 -- start_item --> Q
    Q -- Grants Req --> D
    D -- Fetches Req --> Q
    D2 -- Signals Done --> Q
    Q -- Unblocks finish_item --> S1
```

## How It Works

1. **Arbitration**: A sequencer can run multiple sequences simultaneously. If two sequences call `start_item()` at the same time, the sequencer uses arbitration (e.g., Round Robin, FIFO, Strict) to decide which sequence gets to send its transaction to the driver next.
2. **Pull Model**: The Driver is the master of timing. The sequence pushes a transaction to the sequencer, but the transaction sits there until the Driver explicitly calls `get_next_item()`.

## `m_sequencer` vs `p_sequencer`

This is a critical concept when sequences need access to resources in the testbench.

*   **`m_sequencer`**: A default, generic handle of type `uvm_sequencer_base`. Every sequence has this handle. It simply points to the sequencer the sequence is running on. However, because it is of the generic base type, you *cannot* access custom variables inside your specific sequencer using `m_sequencer`.
*   **`p_sequencer`**: A typed handle to your specific sequencer class (e.g., `axi_sequencer`). You use the `uvm_declare_p_sequencer(axi_sequencer)` macro to generate it. This automatically casts `m_sequencer` to `p_sequencer`.

### Why use `p_sequencer`?
If your `axi_sequencer` has a configuration object or a virtual interface handle that the sequence needs to read, the sequence *must* use `p_sequencer.cfg` to access it. `m_sequencer.cfg` will cause a compilation error.