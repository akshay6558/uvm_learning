# Concept 06: UVM Sequencers and Agents

## The Agent Component Architecture
An agent is a container that holds the driver, sequencer, and monitor. It defines the structural arrangement of these components and their interactions with the Device Under Test (DUT).

- **Active Agents:** Include the complete sequence generation flow. They drive stimulus into the DUT and observe the results.
- **Passive Agents:** Contain only the monitor. They passively observe transactions without affecting the DUT's behavior.

### Typical Active Agent Flow
```mermaid
flowchart LR
    subgraph Agent[Agent Components]
        Monitor[Monitor]
        Sequencer[Sequencer]
        Driver[Driver]
    end
    DUT[Device Under Test]

    Sequencer -- seq_item_port --> Driver
    Driver -- wdata/controls --> DUT
    DUT -- rdata/responses --> Monitor
    Monitor -- analysis_port --> Scoreboard[Scoreboard/Coverage]
```

## Sequencers: `m_sequencer` vs `p_sequencer`

A sequencer acts as an arbiter between sequences and the driver, routing transactions and coordinating responses. Inside a sequence, two special sequencer handles define the environment:

1. **`m_sequencer`:** A generic built-in handle (`uvm_sequencer_base`) referring to the sequencer the sequence is currently running on. It lacks specific information about the specialized components or properties of the custom sequencer.
2. **`p_sequencer`:** A strongly-typed pointer to your custom sequencer class. It allows a sequence to access specific variables, configuration objects, or methods defined inside the specialized sequencer.

### How to use `p_sequencer`
You must use the `uvm_declare_p_sequencer()` macro within your sequence definition. The macro automatically casts `m_sequencer` to `p_sequencer` of the correct type.

```systemverilog
class my_sequence extends uvm_sequence#(my_item);
    // Declare the custom sequencer type
    `uvm_declare_p_sequencer(my_custom_sequencer)

    task body();
        // Access properties defined inside the custom sequencer
        int id = p_sequencer.sequencer_id;
        // ...
    endtask
endclass
```