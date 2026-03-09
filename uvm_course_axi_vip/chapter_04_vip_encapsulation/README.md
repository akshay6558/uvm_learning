# Chapter 4: VIP Encapsulation & Configuration

## 🎯 Goal
Combine everything you've built (Sequencer, Driver, Monitor, Coverage) into a reusable block called an "Agent". Learn how to configure this Agent dynamically using `uvm_config_db` and a Configuration Object without modifying the source code.

## 📖 Theory

### 1. The Verification IP (VIP) and Agent
A **Verification IP (VIP)** is a pre-packaged, reusable set of UVM components that verify a specific standard protocol (like AXI, PCIe, or Ethernet).
The core of a VIP is the **Agent**. An Agent is a `uvm_component` that encapsulates the Sequencer, Driver, and Monitor for a single interface.

By grouping these together, a user simply drops your AXI Agent into their testbench, connects the virtual interface, and they are ready to verify their SoC!

### 2. Configuration Objects
If your VIP is truly reusable, it must be flexible.
* What if the user only wants to observe the bus? (They don't want a Driver or Sequencer).
* What if the user wants to turn off Coverage collection to speed up simulation?
* What if the user wants to inject protocol errors to test their error-handling logic?

You solve this by creating a **Configuration Object** (e.g., `axi_agent_config` extending `uvm_object`). It contains simple flags (`uvm_active_passive_enum is_active`, `bit has_coverage`, `int error_injection_prob`).

### 3. `uvm_config_db`
The `uvm_config_db` is a global database (like a dictionary/hash map) that UVM components use to pass data to each other.
1. The **Test** creates the Configuration Object, sets the flags (e.g., `is_active = UVM_PASSIVE`), and stores it in the `uvm_config_db`.
2. The **Agent** retrieves the Configuration Object from the database during its `build_phase`.
3. If `is_active == UVM_PASSIVE`, the Agent's `build_phase` skips creating the Sequencer and Driver, saving memory and preventing driving conflicts.

This mechanism allows the highest-level components (Tests) to control the behavior of the lowest-level components (Drivers, Monitors) without needing to pass parameters through every level of the hierarchy.

---

## 🚦 Checkpoints
Test your understanding before diving into the code.
Open `checkpoints.md` and answer the questions. Check your answers in `checkpoints_solutions.md`.

---

## 💻 Practice
Navigate to the `practice/` directory.

### Your Tasks:
1. **`axi_agent_config.sv`**: Create a UVM configuration object containing flags for `is_active` and `has_coverage`.
2. **`axi_agent.sv`**: Implement the UVM Agent. Retrieve the configuration object from the database and conditionally build the Sequencer, Driver, and Coverage collector based on the config flags.

*Look for the `// TODO` comments in the code.*

Compare your implementation with the reference code in the `solutions/` directory!