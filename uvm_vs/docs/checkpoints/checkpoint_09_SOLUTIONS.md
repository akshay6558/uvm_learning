# Checkpoint 09 Solutions: Advanced UVM Concepts

## Answers

1. **What is the main purpose of `uvm_config_db` in a UVM testbench?**
   - It is a database used to store and retrieve configuration parameters and interface handles across the UVM component hierarchy, allowing higher-level components to configure lower-level components without hardcoded hierarchical paths.

2. **Why pass a virtual interface via `uvm_config_db` rather than using direct paths?**
   - Reusability and flexibility. Using direct hierarchical paths (e.g., `top.tb.axi_if`) ties the UVM code to a specific testbench structure. Using `uvm_config_db` decouples the UVM environment from the static module hierarchy, making the environment highly reusable.

3. **What is the fundamental difference between an Active Agent and a Passive Agent?**
   - **Active Agent:** Contains a Sequencer, Driver, and Monitor. It drives stimulus into the DUT.
   - **Passive Agent:** Contains ONLY a Monitor. It observes activity on the interface but does not drive it.

4. **What is a Virtual Sequence, and how does it differ from a standard sequence?**
   - A standard sequence generates transaction items for a specific driver. A virtual sequence acts as a high-level orchestrator; it does not generate items directly, but instead starts other sub-sequences on their respective sequencers to coordinate complex traffic.

5. **Why do we typically start a virtual sequence on `null`?**
   - Because a virtual sequence does not generate physical transactions meant for a specific driver's sequencer. It only needs to execute its `body()` task to launch other sequences. Therefore, it does not need to be bound to a specific physical sequencer.

6. **Explain the difference between `m_sequencer` and `p_sequencer`. When must you use `p_sequencer`?**
   - `m_sequencer` is the default, generic base-class handle (`uvm_sequencer_base`) provided by UVM inside every sequence.
   - `p_sequencer` is a strongly-typed handle to a specific, custom sequencer class.
   - You **must** use `p_sequencer` (declared via the `uvm_declare_p_sequencer` macro) when your sequence needs to access specific properties, configuration objects, or functions that are defined inside your custom sequencer and not in the generic base class.
