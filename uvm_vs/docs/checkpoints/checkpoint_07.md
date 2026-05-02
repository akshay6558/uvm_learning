# Checkpoint 07: UVM Architecture & Config DB

**Instructions:** Answer the following questions based on the UVM architecture phase.

1. Which method is used to place an integer value into the configuration database?
   - [ ] A) `uvm_config_db#(int)::put()`
   - [ ] B) `uvm_config_db#(int)::set()`
   - [ ] C) `uvm_config_db_set()`

2. What determines if a `uvm_agent` should instantiate a sequencer and a driver?
   - [ ] A) `get_is_active() == UVM_ACTIVE`
   - [ ] B) The environment automatically decides based on the testbench name.
   - [ ] C) `get_is_active() == UVM_PASSIVE`

3. What is the primary difference between `m_sequencer` and `p_sequencer` in a sequence?

4. Why does a monitor use an analysis port (`uvm_analysis_port`) instead of a regular blocking/non-blocking port?
