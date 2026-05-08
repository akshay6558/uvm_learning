# Concept: UVM Component Architecture

This document provides a roadmap for Phase 3 (Advanced Architecture).

## 1. uvm_config_db
A type-safe database used to pass configuration objects and virtual interfaces from the test down to the lowest level components (like drivers and monitors) without needing explicit port connections.

```systemverilog
// Set in test:
uvm_config_db#(virtual axi_if)::set(this, "env.agent.*", "vif", axi_vif);

// Get in driver:
uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif);
```

## 2. Agent Structure
Agents encapsulate a protocol.

```mermaid
graph TD
    subgraph AXI Agent
        S[Sequencer] -->|req| D[Driver]
        D -->|rsp| S
        M[Monitor]
    end
    D <-->|Virtual Interface| DUT
    DUT -->|Virtual Interface| M
```
- **Active Agent**: Instantiates Sequencer, Driver, and Monitor. Used to drive traffic.
- **Passive Agent**: Instantiates ONLY the Monitor. Used to observe traffic (e.g., for a scoreboard).

## 3. Monitor
- Purely passive.
- Observes the virtual interface, reconstructs the pin-level activity into a transaction (e.g., `axi_item`), and broadcasts it out via an analysis port.

## 4. Driver-Sequencer Handshake
- `get_next_item()`: Driver asks sequencer for next item (blocking).
- `item_done()`: Driver tells sequencer it has finished sending the item.

## 5. m_sequencer vs p_sequencer
When a sequence runs, it needs to access variables/methods specific to the custom sequencer it is running on.

- `m_sequencer`: A generic handle of type `uvm_sequencer_base` available in every sequence.
- `p_sequencer`: A casted handle of your specific sequencer type (e.g., `axi_sequencer`).

Created using a macro inside the sequence:
```systemverilog
`uvm_declare_p_sequencer(axi_sequencer)
```
This allows the sequence to do: `p_sequencer.my_custom_config_var`.
