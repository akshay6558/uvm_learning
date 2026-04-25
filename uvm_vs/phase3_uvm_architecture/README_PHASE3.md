# Phase 3: UVM Architecture and Coordination

## 🎯 Learning Objectives

This phase explores the core architecture of UVM, focusing on how components are structured, configured, and how they communicate. We will delve into the standard UVM hierarchy (Agents, Monitors, Drivers) and advanced concepts like the Configuration Database (`uvm_config_db`) and virtual sequencer architectures.

### Key Topics:
1.  **UVM Configuration Database (`uvm_config_db`):** Passing virtual interfaces and configuration objects down the testbench hierarchy.
2.  **UVM Component Architecture:** The roles and structure of Monitors, Agents, and Drivers.
3.  **Sequencer Architecture (`p_sequencer` vs `m_sequencer`):** Understanding the default `m_sequencer` and when/how to use the typed `p_sequencer` macro for accessing sequencer resources from a sequence.

## 🗂️ File Structure

```
phase3_uvm_architecture/
├── README_PHASE3.md                  # This file
├── config_db_practice.sv             # TODO practice file for uvm_config_db
├── config_db_practice_SOLUTIONS.sv   # Solutions for config_db practice
├── p_sequencer_practice.sv           # TODO practice file for p_sequencer usage
└── p_sequencer_practice_SOLUTIONS.sv # Solutions for p_sequencer practice
```

## 🧠 Conceptual Visualizations

### The `uvm_config_db` Flow

```mermaid
sequenceDiagram
    participant Top as tb_top (Module)
    participant Test as base_test (uvm_test)
    participant Env as base_env (uvm_env)
    participant Agent as base_agent (uvm_agent)
    participant Driver as base_driver (uvm_driver)

    Top->>Test: uvm_config_db#(virtual if)::set(null, "uvm_test_top.*", "vif", intf)
    Test->>Env: Passes config obj down hierarchy
    Env->>Agent: Configures Agent (Active/Passive)
    Agent->>Driver: Driver looks up "vif"
    Note over Driver: uvm_config_db#(virtual if)::get(this, "", "vif", vif)
```

### `m_sequencer` vs `p_sequencer`

```mermaid
flowchart LR
    subgraph uvm_sequence
        S[My Sequence]
    end
    subgraph uvm_sequencer
        M[m_sequencer (Base Type)]
        P[p_sequencer (Derived Type)]
        R[(Sequencer Resources)]
    end

    S -->|Default Access| M
    M -.->|Cannot Access| R
    S -->|$cast / uvm_declare_p_sequencer| P
    P -->|Full Access| R
```

## 📝 Next Steps
- Complete the TODOs in `config_db_practice.sv` and `p_sequencer_practice.sv`.
- Verify understanding by comparing against the `_SOLUTIONS` files.
- Complete Checkpoints 09 and 10 in the `docs/checkpoints/` directory.
