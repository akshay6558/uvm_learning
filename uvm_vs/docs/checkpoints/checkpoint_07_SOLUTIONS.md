# Checkpoint 07: UVM Components - SOLUTIONS

## Answers

1. **What is the difference between `uvm_config_db::set()` and `uvm_config_db::get()`? What are their typical use cases?**
   - **Answer:** `set()` stores a value/object into the database from a higher-level component (e.g., `uvm_test` setting configuration for an agent). `get()` retrieves the value from the database from a lower-level component (e.g., an agent fetching its configuration to determine if it should be active or passive).

2. **Why do we conditionally instantiate the Driver and Sequencer in an Agent based on `is_active`?**
   - **Answer:** An agent can be configured as `UVM_ACTIVE` (driving stimulus) or `UVM_PASSIVE` (only monitoring). A passive agent only needs a Monitor. Instantiating a Driver and Sequencer in a passive agent would waste memory and could potentially cause unconnected port errors or unexpected traffic.

3. **What UVM mechanism does a Monitor use to send transactions to a Scoreboard?**
   - **Answer:** A Monitor uses a `uvm_analysis_port`. The scoreboard implements a `uvm_analysis_export` and an `write()` function. The port allows the monitor to broadcast transactions to zero, one, or many connected subscribers without knowing who they are.

4. **Why is the `` `uvm_declare_p_sequencer `` macro necessary when writing sequences?**
   - **Answer:** The default built-in sequencer handle (`m_sequencer`) is of the base type `uvm_sequencer_base`. If your sequence needs to access custom fields or configurations stored on your specific extended sequencer, you must cast it. The macro creates a typed pointer `p_sequencer` and handles the `$cast` automatically, allowing direct access to custom properties (e.g., `p_sequencer.my_cfg`).
