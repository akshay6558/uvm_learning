# Checkpoint 07 SOLUTIONS: UVM Architecture & Config DB

**Instructions:** Answer the following questions based on the UVM architecture phase.

1. Which method is used to place an integer value into the configuration database?
   - [ ] A) `uvm_config_db#(int)::put()`
   - [x] B) `uvm_config_db#(int)::set()`
   - [ ] C) `uvm_config_db_set()`

2. What determines if a `uvm_agent` should instantiate a sequencer and a driver?
   - [x] A) `get_is_active() == UVM_ACTIVE`
   - [ ] B) The environment automatically decides based on the testbench name.
   - [ ] C) `get_is_active() == UVM_PASSIVE`

3. What is the primary difference between `m_sequencer` and `p_sequencer` in a sequence?
   **Answer:** `m_sequencer` is a default, generic sequencer handle (`uvm_sequencer_base`) available in all sequences. `p_sequencer` is a user-declared, strongly-typed handle that is cast from `m_sequencer`, allowing the sequence to access custom properties or methods specific to that sequencer.

4. Why does a monitor use an analysis port (`uvm_analysis_port`) instead of a regular blocking/non-blocking port?
   **Answer:** An analysis port implements a one-to-many communication scheme (broadcast) via the `write()` method. This allows a single monitor to send transaction data to multiple listeners (like scoreboards and coverage collectors) simultaneously without blocking execution.
