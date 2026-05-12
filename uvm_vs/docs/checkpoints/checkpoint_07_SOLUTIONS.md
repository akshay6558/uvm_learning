# Checkpoint 07: Monitors and Analysis Ports - SOLUTIONS

### Question 1
What is the primary difference in responsibility between a `uvm_driver` and a `uvm_monitor`?

**Answer:**
A `uvm_driver` is an **active** component that receives transactions from a sequencer and physically wiggles the pins on the interface to drive stimulus into the DUT. A `uvm_monitor` is a **passive** component that only observes the pins, reassembles the observed activity into transactions, and broadcasts them.

### Question 2
You want your monitor to broadcast transactions to multiple components (like a scoreboard and a coverage collector). What specific TLM object should you instantiate in the monitor?

**Answer:**
`uvm_analysis_port` (specifically, `uvm_analysis_port #(transaction_type)`).

### Question 3
True or False: Calling `ap.write(tr)` in a monitor will cause the monitor to pause and wait if a connected scoreboard is busy performing a long computation in its `write()` function.

**Answer:**
**False.** However, it's slightly nuanced. The `write()` function call executes as a normal SystemVerilog function call in the same thread. Therefore, functions are 0-time and cannot contain blocking statements (`wait`, `#10`, `@(posedge clk)`). If a scoreboard attempts a long 0-time computation (like a massive loop), it *would* technically stall the simulation thread, but TLM analysis ports are architecturally defined as non-blocking, meaning they don't wait for acknowledgments or handshake signals from the receiver. Receivers must implement `write()` as a `function` (not a `task`), enforcing the 0-time constraint.
