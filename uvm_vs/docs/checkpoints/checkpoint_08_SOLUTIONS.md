# Checkpoint 08 Solutions: UVM Components

## Answers

1. **What is the difference between an Active Agent and a Passive Agent?**
   > An Active Agent (`UVM_ACTIVE`) contains a sequencer, driver, and monitor, and is used to drive stimulus. A Passive Agent (`UVM_PASSIVE`) contains only a monitor, and is used strictly for observation.

2. **Why do monitors use `uvm_analysis_port` instead of standard put/get ports?**
   > An analysis port implements a broadcast pattern (publish/subscribe). The monitor doesn't need to know who is listening (Scoreboard, Coverage, or nothing), and writing to it is non-blocking.

3. **In the `uvm_config_db`, what happens if you try to `get()` a variable but no one ever called `set()` for it?**
   > The `get()` function will return `0` (false), and the local variable passed to it will retain its previous or default value. This is why we usually wrap `get()` in an `if` statement to trigger a fatal error if it fails.

4. **Why do we need the `uvm_declare_p_sequencer` macro? Why isn't `m_sequencer` enough?**
   > `m_sequencer` is a handle of the base type `uvm_sequencer_base`, so it cannot access custom variables added to your specific derived sequencer class. The macro creates `p_sequencer`, which is correctly type-casted to your specific sequencer.
