# Concept 5: UVM Architecture Overview

## The Big Picture

The Universal Verification Methodology (UVM) provides a standardized, object-oriented framework for building reusable testbenches.

### UVM Component Hierarchy

```mermaid
graph TD
    Test[uvm_test] --> Env[uvm_env]
    Env --> Agent1[Master Agent]
    Env --> Agent2[Slave Agent]
    Env --> Scoreboard[Scoreboard]

    Agent1 --> Sqr1[Sequencer]
    Agent1 --> Drv1[Driver]
    Agent1 --> Mon1[Monitor]

    Agent2 --> Sqr2[Sequencer]
    Agent2 --> Drv2[Driver]
    Agent2 --> Mon2[Monitor]

    Drv1 -.-> IF[Virtual Interface]
    Mon1 -.-> IF
    Drv2 -.-> IF
    Mon2 -.-> IF
```

## Key Components

1.  **Test (`uvm_test`):** The top-level component. It instantiates the environment, configures it via `uvm_config_db`, and starts sequences.
2.  **Environment (`uvm_env`):** Groups related agents and scoreboards together.
3.  **Agent (`uvm_agent`):** Encapsulates verification components for a specific protocol interface (e.g., AXI Agent).
    *   **Sequencer:** Routes sequences to the driver.
    *   **Driver:** Translates transaction objects (Sequence Items) into pin-level wiggles on the interface.
    *   **Monitor:** Observes pin-level activity and reconstructs transaction objects to send to scoreboards/coverage.

## Sequence-Sequencer-Driver Flow

```mermaid
sequenceDiagram
    participant Seq as Sequence
    participant Sqr as Sequencer
    participant Drv as Driver

    Seq->>Sqr: start_item(req)
    Sqr->>Seq: grant (wait until Drv ready)
    Note over Seq: randomize(req)
    Seq->>Sqr: finish_item(req)
    Sqr->>Drv: get_next_item(req)
    Note over Drv: Drive pins
    Drv->>Sqr: item_done()
    Sqr->>Seq: item finished
```
