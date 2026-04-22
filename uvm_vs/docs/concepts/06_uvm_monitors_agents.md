# 06. UVM Monitors and Agents

## The Monitor
A monitor is a passive component. It observes the pins on the virtual interface and reconstructs transactions (sequence items) to send out via analysis ports.

```mermaid
graph LR
    VIF[Virtual Interface] -->|Observed Signals| Mon[Monitor]
    Mon -->|Writes Transaction| AP((Analysis Port))
    AP --> SB[Scoreboard]
    AP --> Cov[Coverage Collector]
```

**Rules for Monitors:**
1. NEVER drive signals. Only read them.
2. Only use clock edges or interface events to sample data.
3. Broadcast parsed items via `uvm_analysis_port`.

## The Agent
An agent is a container that groups a Sequencer, Driver, and Monitor that deal with the same protocol (e.g., an AXI Agent).

```mermaid
graph TD
    Agent[UVM Agent]
    subgraph Active Agent
        Seq[Sequencer] -->|Transactions| Drv[Driver]
        Drv --> VIF[Virtual Interface]
    end
    subgraph Passive Components
        VIF --> Mon[Monitor]
    end
    Agent --> Seq
    Agent --> Drv
    Agent --> Mon
```

### Active vs. Passive Agents
- **Active (`UVM_ACTIVE`):** Contains Sequencer, Driver, and Monitor. Used to drive stimulus to the DUT.
- **Passive (`UVM_PASSIVE`):** Contains ONLY the Monitor. Used to simply observe traffic on an interface (e.g., checking outputs, or monitoring internal standard interfaces).
