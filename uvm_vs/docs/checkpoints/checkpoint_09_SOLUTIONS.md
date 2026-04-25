# Checkpoint 09 Solutions: UVM Architecture

1.  **What components are instantiated inside an active `uvm_agent`? What is instantiated inside a passive `uvm_agent`?**
    - **Answer:** An active agent instantiates a Sequencer, a Driver, and a Monitor. A passive agent instantiates ONLY a Monitor.

2.  **Why do we use `uvm_config_db` to pass virtual interfaces instead of hierarchical paths (e.g., `tb_top.vif`)?**
    - **Answer:** Hardcoding hierarchical paths breaks reusability. If you move the agent to a different testbench or a SoC level environment, the absolute path `tb_top.vif` will no longer exist. `uvm_config_db` allows the environment to remain independent of where it is instantiated.

3.  **If `uvm_config_db::get()` fails to find a virtual interface in a driver's build_phase, what is the best practice for handling it?**
    - **Answer:** Trigger a `uvm_fatal`. The driver cannot physically do its job without a connection to the DUT pins, so the simulation should be aborted immediately rather than running and failing mysteriously later.

4.  **Which UVM component is responsible for reconstructing pin-level wiggles back into a `uvm_sequence_item` transaction?**
    - **Answer:** The Monitor.
