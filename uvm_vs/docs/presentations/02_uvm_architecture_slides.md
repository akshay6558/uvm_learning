# Slide Deck: UVM Architecture

---
## Slide 1: The UVM Component Hierarchy

```mermaid
flowchart TD
    Test[uvm_test] --> Env[uvm_env]
    Env --> Agent[uvm_agent]
    Agent --> Drv[uvm_driver]
    Agent --> Seq[uvm_sequencer]
    Agent --> Mon[uvm_monitor]
    Env --> SB[uvm_scoreboard]
```
- **Test:** Configures and starts the environment.
- **Env:** Connects components together.
- **Agent:** Interface-specific container.

---
## Slide 2: Active vs Passive Agents
- **Active Agent:** Drives traffic. Contains Sequencer, Driver, Monitor.
- **Passive Agent:** Observes traffic. Contains ONLY a Monitor.
- *Controlled via `is_active` flag (UVM_ACTIVE / UVM_PASSIVE).*

---
## Slide 3: The `uvm_config_db`

```mermaid
sequenceDiagram
    participant Top
    participant Test
    participant Driver
    Top->>Test: set("vif")
    Note over Top,Test: Passes virtual interface down
    Test->>Driver: get("vif")
    Note over Test,Driver: Driver connects to physical pins
```
- Avoids hardcoded paths.
- Hierarchy-aware configuration.

---
## Slide 4: `m_sequencer` vs `p_sequencer`
- **m_sequencer:** Default base handle (`uvm_sequencer_base`). Cannot access custom properties.
- **p_sequencer:** Typed handle created by `` `uvm_declare_p_sequencer ``.
- *Use `p_sequencer` when a sequence needs access to resources stored inside the sequencer!*
