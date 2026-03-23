# Concept 6: UVM Agent Architecture

## The Role of an Agent

In UVM, an **Agent** is a specialized container component that represents a single interface protocol (e.g., AXI Master, AHB Slave, SPI, I2C). The agent encapsulates the components responsible for interacting with that specific protocol.

### Why use Agents?
1. **Reusability:** You write an AXI Agent once and instantiate it in any testbench that uses an AXI interface.
2. **Encapsulation:** Groups related verification components (Sequencer, Driver, Monitor) together.
3. **Configuration:** Agents can be configured to be either `UVM_ACTIVE` (driving stimulus) or `UVM_PASSIVE` (only monitoring).

## Standard Agent Components

```mermaid
graph TD
    subgraph Agent [AXI Master Agent]
        direction TB
        C[Config Object: active/passive]

        subgraph Active Components
            S(Sequencer) --> |req| D(Driver)
            D -.-> |rsp| S
        end

        M(Monitor)
    end

    T((Testbench Env)) --> C

    D ==> |Virtual Interface| I[SystemVerilog Interface]
    I ==> |Virtual Interface| M

    style Agent fill:#f5f5f5,stroke:#333,stroke-width:2px
    style S fill:#bbf,stroke:#333
    style D fill:#fbb,stroke:#333
    style M fill:#bfb,stroke:#333
    style I fill:#f9f,stroke:#333,stroke-width:4px
```

### 1. Sequencer (`uvm_sequencer`)
- **Role:** The traffic controller.
- **Function:** It receives generated transaction objects (sequence items) from Sequences and passes them to the Driver. It also routes responses from the Driver back to the Sequence.
- **Key Concept:** It is purely a routing mechanism. It does *not* generate data or toggle pins.

### 2. Driver (`uvm_driver`)
- **Role:** The protocol executor.
- **Function:** It pulls transactions from the Sequencer (via `get_next_item()`), translates the abstract data (e.g., `addr=0x100, data=0xFF`) into physical pin wiggles on the virtual interface according to the protocol timing (e.g., asserting `AWVALID`, waiting for `AWREADY`).
- **Key Concept:** It converts Transaction level to Pin level (TLM to RTL).

### 3. Monitor (`uvm_monitor`)
- **Role:** The observer.
- **Function:** It passively watches the virtual interface pins. When it recognizes a complete protocol transaction (e.g., a successful AXI write handshake), it creates a new transaction object, fills it with the observed data, and broadcasts it (via an Analysis Port) to the rest of the testbench (Scoreboards, Coverage collectors).
- **Key Concept:** It converts Pin level back to Transaction level (RTL to TLM).

## Active vs. Passive Mode

An agent's behavior is dictated by its configuration (usually set via `uvm_config_db`).

*   **UVM_ACTIVE:** The agent instantiates the Sequencer, Driver, and Monitor. It is actively driving stimulus into the DUT. (Used for the primary master or slave acting against the DUT).
*   **UVM_PASSIVE:** The agent ONLY instantiates the Monitor. The Sequencer and Driver are not built. (Used when another master is driving the bus, and the testbench only needs to observe the traffic).

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
