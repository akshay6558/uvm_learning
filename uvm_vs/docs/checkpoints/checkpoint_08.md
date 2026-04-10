# Checkpoint 08: UVM Architecture

Test your knowledge of the UVM architecture concepts covered in Phase 4.

## Q1: `uvm_config_db`
You need to pass a virtual interface from your `tb_top` module to a driver inside your UVM environment. Why do we use `uvm_config_db` for this instead of simply passing it as an argument to the class constructor `new()`?

**Answer:**
[Write your answer here]

## Q2: Monitors
A junior engineer wrote a monitor that asserts the `ready` signal on an AXI bus to acknowledge a transaction. What is fundamentally wrong with this design?

**Answer:**
[Write your answer here]

## Q3: Active vs Passive Agents
When you instantiate a VIP (Verification IP) agent for a protocol where the DUT is acting as the Master and the VIP is just observing the bus traffic to check for protocol violations, how should the agent be configured? Which UVM components are created inside the agent in this mode?

**Answer:**
[Write your answer here]

## Q4: `m_sequencer` vs `p_sequencer`
Inside a sequence's `body()` task, you need to check a configuration variable `max_burst_length` that is defined inside your custom `my_axi_sequencer`. Explain why using `m_sequencer.max_burst_length` will result in a compile error, and what you should do instead.

**Answer:**
[Write your answer here]
