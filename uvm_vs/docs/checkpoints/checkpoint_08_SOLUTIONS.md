# Checkpoint 08 Solutions: UVM Architecture

## Q1: `uvm_config_db`
You need to pass a virtual interface from your `tb_top` module to a driver inside your UVM environment. Why do we use `uvm_config_db` for this instead of simply passing it as an argument to the class constructor `new()`?

**Answer:**
UVM components must adhere to strict constructor signatures (e.g., `new(string name, uvm_component parent)`). You cannot arbitrarily add arguments to the `new` function of a `uvm_component` because the UVM factory uses these standardized signatures to dynamically create objects. Therefore, we use the `uvm_config_db` to fetch configuration data and virtual interfaces during the `build_phase` without altering constructors.

## Q2: Monitors
A junior engineer wrote a monitor that asserts the `ready` signal on an AXI bus to acknowledge a transaction. What is fundamentally wrong with this design?

**Answer:**
Monitors must **never** drive signals. A monitor is strictly a passive observer. It should only sample signals. If a component needs to drive a signal like `ready` to acknowledge a transaction, that logic belongs in a Driver (specifically, a Slave Driver), not a monitor. Driving signals from a monitor violates the core UVM architecture and can cause multiple-driver conflicts on the bus.

## Q3: Active vs Passive Agents
When you instantiate a VIP (Verification IP) agent for a protocol where the DUT is acting as the Master and the VIP is just observing the bus traffic to check for protocol violations, how should the agent be configured? Which UVM components are created inside the agent in this mode?

**Answer:**
The agent should be configured as **Passive** (`UVM_PASSIVE`). In this mode, the agent will only build and instantiate the **Monitor**. The Driver and Sequencer are NOT created, saving memory and ensuring the VIP does not accidentally drive the bus.

## Q4: `m_sequencer` vs `p_sequencer`
Inside a sequence's `body()` task, you need to check a configuration variable `max_burst_length` that is defined inside your custom `my_axi_sequencer`. Explain why using `m_sequencer.max_burst_length` will result in a compile error, and what you should do instead.

**Answer:**
`m_sequencer` is a handle of the base type `uvm_sequencer_base`. The base class does not contain the specific property `max_burst_length`, so the compiler throws an error.
To access it, you must use the `uvm_declare_p_sequencer(my_axi_sequencer)` macro at the top of your sequence. This macro creates a handle named `p_sequencer` typed to your specific sequencer class and automatically casts `m_sequencer` to it. You can then safely use `p_sequencer.max_burst_length`.
