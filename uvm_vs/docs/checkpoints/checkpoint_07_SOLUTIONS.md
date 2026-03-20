# Checkpoint 7: SOLUTIONS - UVM Monitors

## Task 1: Conceptual Understanding

1.  **What is the primary difference between a UVM Monitor and a UVM Driver in terms of how they interact with the DUT?**
    *   **Solution:** A driver **actively** drives stimulus onto the DUT's pins. A monitor **passively** observes the DUT's pins without modifying them. Drivers act as sources of data, while monitors act as observers to verify behavior.

2.  **When should an agent be configured as `UVM_PASSIVE` vs. `UVM_ACTIVE`?**
    *   **Solution:** Use `UVM_ACTIVE` when you want the agent to drive traffic (contains Sequencer, Driver, Monitor). Use `UVM_PASSIVE` when another entity is already driving the bus, and you only need to observe the activity (contains only a Monitor).

3.  **What mechanism does a monitor use to send transactions to other components (like a scoreboard)? Explain how it works.**
    *   **Solution:** The monitor uses a `uvm_analysis_port`. It provides a `write()` method. When the monitor calls `ap.write(transaction)`, the port broadcasts the transaction to any connected subscribers (like scoreboards or coverage collectors). The call is void and non-blocking.

## Task 2: Code Analysis

Examine the following snippet of a monitor's `run_phase` and identify three potential issues or areas for improvement:

```systemverilog
virtual task run_phase(uvm_phase phase);
  my_transaction req;
  req = my_transaction::type_id::create("req"); // Issue 1: Created outside loop

  forever begin
    @(posedge vif.clk);
    if (vif.valid) begin
      req.data = vif.data;
      req.addr = vif.addr;
      ap.write(req); // Issue 1: Re-writing the same object instance
      vif.ack = 1'b1; // Issue 2: Monitor is driving signals!
    end
  end
endtask
```

### Solutions:

*   **Issue 1: Object Instantiation (The "Same Pointer" Bug).**
    The `req` object is created *outside* the `forever` loop. This means the monitor is constantly updating the same physical memory location and broadcasting the same object pointer over and over. If the scoreboard is slow to process it, it will see the last value written, not the historical sequence of values.
    *Fix:* Move `req = my_transaction::type_id::create("req");` *inside* the `forever` loop, immediately after `if (vif.valid)` or `clone()` before writing.

*   **Issue 2: Monitors Must Be Passive.**
    The monitor is actively driving `vif.ack = 1'b1;`. This violates the core rule of monitors: they only observe, they never drive. Driving signals can cause contention on the bus and ruin the simulation.
    *Fix:* Remove the line `vif.ack = 1'b1;`. If an ack is needed, the driver should handle it.

*   **Issue 3: Sampling Timing.**
    While not strictly a bug without seeing the interface definition, sampling directly on `@(posedge vif.clk)` can sometimes lead to race conditions if the signals (`vif.valid`, `vif.data`) change exactly on the clock edge. It's often safer to sample shortly *after* the clock edge or use a clocking block.
    *Fix:* Consider using a clocking block defined in the interface, or sample using a non-blocking assignment or a slight delay if necessary depending on the protocol requirements.
