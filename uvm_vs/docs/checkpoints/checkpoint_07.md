# Checkpoint 07: Architecture & Virtual Sequences

Test your understanding of UVM Architecture, Config_DB, and Virtual Sequences.

## Questions

### Q1: Config_DB
Why is it recommended to use `uvm_config_db` to pass virtual interfaces to a driver, rather than passing them through constructor arguments?

**Your Answer:**
*(write answer here)*

### Q2: Agents
What is the difference between `UVM_ACTIVE` and `UVM_PASSIVE` agents, and which internal components does a passive agent instantiate?

**Your Answer:**
*(write answer here)*

### Q3: Monitor vs Driver
Why does a Driver wait for `get_next_item()` from a sequencer, while a Monitor does not?

**Your Answer:**
*(write answer here)*

### Q4: Virtual Sequences
Does a Virtual Sequence directly drive pins on the DUT interface? If not, what is its primary purpose?

**Your Answer:**
*(write answer here)*

### Q5: m_sequencer vs p_sequencer
Explain why the `` `uvm_declare_p_sequencer `` macro is necessary when dealing with custom Virtual Sequencers.

**Your Answer:**
*(write answer here)*
