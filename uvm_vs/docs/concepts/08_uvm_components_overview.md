# Concept 08: UVM Components Overview

## UVM Class Hierarchy
Understanding the basic components forms the foundation for building any UVM environment.

```mermaid
graph TD
    uvm_object --> uvm_component
    uvm_object --> uvm_sequence_item
    uvm_object --> uvm_sequence

    uvm_component --> uvm_env
    uvm_component --> uvm_agent
    uvm_component --> uvm_monitor
    uvm_component --> uvm_driver
    uvm_component --> uvm_sequencer
```

## Core Components

### 1. `uvm_config_db`
A centralized database for passing configuration objects and virtual interfaces from the test top down through the UVM hierarchy without needing to route them through constructors.
*   `uvm_config_db#(type)::set(context, inst_name, field_name, value)`
*   `uvm_config_db#(type)::get(context, inst_name, field_name, value)`

### 2. Agents
An agent groups verification components specific to a single interface.
*   **Active Agent:** Contains a Sequencer, Driver, and Monitor. Generates stimulus.
*   **Passive Agent:** Contains only a Monitor. Used for observation only.

### 3. Monitor
Passively observes the physical interface, converts pin-level wiggles into transaction-level objects (`uvm_sequence_item`), and broadcasts them (usually via analysis ports) to scoreboards and coverage collectors.

### 4. Sequencer & Driver
*   **Sequencer:** An arbiter that controls the flow of `uvm_sequence_item`s from sequences to the driver.
*   **Driver:** Retrieves items from the sequencer, translates them into pin-level wiggles, and drives the DUT.

## Sequences and Sequencers

### m_sequencer vs. p_sequencer
*   `m_sequencer`: A built-in handle of type `uvm_sequencer_base` inside every `uvm_sequence`. It points to the sequencer running the sequence, but lacks user-defined fields.
*   `p_sequencer`: A specialized handle (created via `uvm_declare_p_sequencer`) that casts `m_sequencer` to your specific sequencer type, allowing access to custom properties (like config objects or interface handles) inside the sequencer.

### Virtual Sequences
A virtual sequence is a sequence that controls and coordinates *multiple* sequencers. It does not generate items itself; instead, it starts other sequences on specific sub-sequencers. It runs on a "virtual sequencer" (or null sequencer) which has handles to the physical sequencers.

```mermaid
graph TD
    VSeq[Virtual Sequence] -->|Starts SeqA| SeqA
    VSeq -->|Starts SeqB| SeqB
    SeqA -->|Sends Items| SeqrA[Sequencer A]
    SeqB -->|Sends Items| SeqrB[Sequencer B]
```
