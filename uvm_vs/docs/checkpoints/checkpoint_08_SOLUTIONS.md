# Checkpoint 08 Solutions: UVM Advanced Components

## Answers

1.  **Config DB:** The primary purpose is to pass configuration objects, virtual interfaces, or specific values from higher levels of the testbench down to lower levels without needing to hardcode hierarchical paths. It decouples the components from the testbench structure.
2.  **Config DB:**
    *   **Context (`cntxt`):** The starting point in the hierarchy for the search/set. Often `this` within components, or `null` from the top module.
    *   **Instance Name (`inst_name`):** The relative path from the context to where the configuration applies. Can use wildcards like `*`.
    *   **Field Name (`field_name`):** A string representing the key or name of the variable being stored.
    *   **Value (`value`):** The actual data, object, or interface being stored or retrieved.
3.  **Agents:** An Active Agent drives stimulus into the DUT and monitors responses; it contains a sequencer, driver, and monitor. A Passive Agent only observes transactions and does not interact with or drive the DUT; it contains only a monitor.
4.  **Sequencers:** `m_sequencer` is a generic handle of type `uvm_sequencer_base` built into every sequence, referring to the sequencer it runs on. `p_sequencer` is a type-cast pointer specifically associated with your custom sequencer class, allowing the sequence to access specialized variables or functions defined within that custom sequencer.
5.  **Sequencers:** You must use the ``` `uvm_declare_p_sequencer(your_custom_sequencer_type) ``` macro within the sequence definition.