# Concept 7: UVM Components Overview

## UVM Components vs. Objects

While UVM objects (like sequences and sequence items) are dynamic and created/destroyed frequently during simulation, UVM components are the static structural building blocks of the testbench. They are instantiated during the `build_phase` and persist throughout the entire simulation, forming a fixed hierarchy.

Every UVM component extends from `uvm_component`.

### 1. The Core Components

#### a. `uvm_monitor`
The "eyes" of the testbench. It passively observes the physical interface, collects pin-level activity, and assembles these signals into high-level transactions (sequence items). It then broadcasts these transactions via an analysis port to other components (like scoreboards or coverage collectors).

#### b. `uvm_driver`
The "hands" of the testbench. It actively receives high-level transactions from a sequencer and translates them into pin-level wiggles on the physical interface according to the specific protocol (e.g., AXI).

#### c. `uvm_sequencer`
The "manager" of transactions. It acts as an arbiter, controlling the flow of transactions between sequences and the driver. It doesn't generate data itself; it just routes it.

#### d. `uvm_agent`
A logical grouping of a sequencer, driver, and monitor that handles a specific interface or protocol.
- **Active Agent**: Contains a sequencer, driver, and monitor. It drives stimulus and monitors the interface.
- **Passive Agent**: Contains only a monitor. It only observes the interface.

#### e. `uvm_env`
The "container" for multiple agents, scoreboards, and coverage collectors. It represents the complete verification environment for a specific DUT or subsystem.

#### f. `uvm_test`
The top-level component that instantiates the environment, configures it (often using `uvm_config_db`), and starts the top-level sequences.

### 2. Sequencer Flavors

Sequencers are the most nuanced components, especially when dealing with complex, multi-agent scenarios.

#### a. The Standard Sequencer
A standard `uvm_sequencer` routes transactions to a single driver.

#### b. The Virtual Sequencer (`vsequencer`)
A `vsequencer` is a sequencer that does *not* connect to a driver. Instead, it contains handles (pointers) to other standard sequencers. Its job is to coordinate multi-protocol or multi-interface traffic by running "virtual sequences" that start sub-sequences on the appropriate standard sequencers.

#### c. `m_sequencer`
Inside any sequence, there is a built-in, hidden variable called `m_sequencer`. This is a generic pointer to the sequencer on which the sequence is currently running. Because it's a generic `uvm_sequencer_base` type, you can't access custom properties of your specific sequencer through it.

#### d. `p_sequencer`
If your sequence needs to access custom properties or handles inside the sequencer it's running on (crucial for virtual sequences), you need a `p_sequencer`. This is a specific, typed pointer to your sequencer.
You define it in your sequence using a macro: `\`uvm_declare_p_sequencer(my_custom_sequencer_type)`. This macro automatically casts the generic `m_sequencer` into the specific `p_sequencer` type.

### 3. Visualizing the Hierarchy

```mermaid
graph TD;
    Test[uvm_test] --> Env[uvm_env];
    Env --> Agent1[uvm_agent (Active)];
    Env --> Agent2[uvm_agent (Passive)];
    Env --> VSeqr[Virtual Sequencer];
    Env --> Scoreboard[uvm_scoreboard];

    Agent1 --> Seqr1[uvm_sequencer];
    Agent1 --> Drv1[uvm_driver];
    Agent1 --> Mon1[uvm_monitor];

    Agent2 --> Mon2[uvm_monitor];

    VSeqr -.->|Controls| Seqr1;
    Seqr1 -->|Sends req| Drv1;
    Drv1 -->|Drives pins| DUT[Design Under Test];
    Mon1 -->|Observes pins| DUT;
    Mon1 -->|Sends trxn| Scoreboard;
    Mon2 -->|Observes pins| DUT;
    Mon2 -->|Sends trxn| Scoreboard;
```

## Check Your Understanding

- Why do we need both `m_sequencer` and `p_sequencer`?
- What distinguishes an active agent from a passive agent?
- Explain the role of a virtual sequencer compared to a standard sequencer.
