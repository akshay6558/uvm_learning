# Checkpoint 09: Advanced UVM Concepts

Test your knowledge of the UVM hierarchy and coordination.

## Questions

1. What is the main purpose of `uvm_config_db` in a UVM testbench?
2. Why is a virtual interface typically passed via `uvm_config_db` from the top-level module to the UVM driver/monitor, rather than using hierarchical paths directly?
3. What is the fundamental difference between an Active Agent and a Passive Agent?
4. What is a Virtual Sequence, and how does it differ from a standard sequence?
5. Why do we typically start a virtual sequence on `null` rather than a specific sequencer?
6. Explain the difference between `m_sequencer` and `p_sequencer`. When must you use `p_sequencer`?
