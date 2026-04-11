# Checkpoint 7: Monitors and Scoreboards - SOLUTIONS

## Question 1: Monitor vs Driver
**Explain in your own words the fundamental difference between a `uvm_driver` and a `uvm_monitor`. Why do we need both?**

*Solution:*
A `uvm_driver` is an *active* component. It takes transactions from the sequencer and translates them into pin-level wiggles on the virtual interface to stimulate the DUT.
A `uvm_monitor` is a *passive* component. It observes the pin-level activity on the virtual interface and reconstructs transactions from what it sees, without driving or altering any signals.
We need both because we want to separate the act of stimulation (driver) from observation (monitor). A scoreboard shouldn't trust what the driver *tried* to do; it needs to know what *actually happened* on the bus, which is what the monitor provides. This also allows the monitor to be reused in passive agents where no driving occurs.

## Question 2: Analysis Ports
**In the `axi_monitor.sv` file, you created a `uvm_analysis_port`.**
**1. What does the `write()` method of the analysis port do?**
**2. Does the monitor know who is receiving the transaction? Why is this important?**

*Solution:*
1. Calling `write()` on the analysis port broadcasts the transaction to any component that has connected its analysis export to this port.
2. No, the monitor has no idea who is receiving the transaction (could be a scoreboard, a coverage collector, zero components, or ten components). This is important because it decouples the components. The monitor is independent and reusable; it just publishes data, and whoever cares can subscribe to it.

## Question 3: Scoreboard implementation
**In your `axi_scoreboard.sv`, you declared an `uvm_analysis_imp`.**
**What is the relationship between the `uvm_analysis_imp` and the `write()` function you implemented in the scoreboard class?**

*Solution:*
The `uvm_analysis_imp` requires the class that instantiates it (the scoreboard) to provide an implementation of the `write()` function. When the monitor calls `write()` on its port, UVM routes that call to the `write()` function implemented in the scoreboard. The `imp` is the mechanism that binds the incoming broadcast to the specific function that processes it.

## Question 4: The Golden Model
**In the scoreboard, we used an associative array `bit [31:0] expected_mem [bit[31:0]];`.**
**Why is an associative array a good choice for simulating AXI memory behavior in a scoreboard, as opposed to a fixed-size array or queue?**

*Solution:*
An associative array is ideal because AXI addresses represent a massive memory space (e.g., 32-bit address space = 4GB). Allocating a fixed-size array of 4GB would consume too much memory and crash the simulator. An associative array only allocates memory for addresses that are actually written to or accessed during the simulation, making it highly memory-efficient for sparse access patterns. A queue wouldn't work easily because we need random access based on address keys, not ordered push/pop operations.
