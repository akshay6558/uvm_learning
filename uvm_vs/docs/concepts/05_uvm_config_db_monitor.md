# UVM Components: Config DB, Monitor, and Agent

## uvm_config_db
The `uvm_config_db` provides a way to pass configuration objects, virtual interfaces, and basic data types down the UVM component hierarchy without needing to explicitly pass them through the constructors.

- **`set(context, inst_name, field_name, value)`**: Places a value into the database.
- **`get(context, inst_name, field_name, value)`**: Retrieves a value from the database.

## UVM Monitor
A passive component that observes activity on the interface and translates pin-level activity into transactions (sequence items). It broadcasts these items to other components (like scoreboards) via an `uvm_analysis_port`.

## UVM Agent
An agent encapsulates the Sequencer, Driver, and Monitor.

```mermaid
graph TD
    Agent[UVM Agent]
    Monitor[UVM Monitor]
    Sequencer[UVM Sequencer]
    Driver[UVM Driver]

    Agent --> Monitor
    Agent -.-> Sequencer
    Agent -.-> Driver

    Sequencer -->|seq_item_port| Driver

    style Agent fill:#f9f,stroke:#333,stroke-width:2px
    style Sequencer stroke-dasharray: 5 5
    style Driver stroke-dasharray: 5 5
```
*Note: The Driver and Sequencer are only built if the agent's `is_active` field is `UVM_ACTIVE`.*
