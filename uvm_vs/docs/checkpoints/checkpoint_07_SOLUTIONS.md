# Checkpoint 7: Monitors and Analysis Ports - SOLUTIONS

## Task: Evaluate understanding of passive observation and broadcasting

### Instructions:
Answer the following questions based on your work in `axi_monitor.sv`.

### Questions to Answer:

1. **Why do monitors sample signals instead of driving them?**
   - Answer: **✅ A monitor is meant to observe bus activity without altering or affecting it. If a monitor drove signals, it could interfere with the DUT or Driver, invalidating the testbench's purpose to check correct behavior.**

2. **Is the `write()` method of a `uvm_analysis_port` blocking or non-blocking? What does this mean for the monitor?**
   - Answer: **✅ It is non-blocking. This means the monitor calls `write()`, broadcasts the transaction instantly in zero simulation time, and immediately continues observing the bus without waiting for subscribers (like scoreboards) to process the item.**

3. **What happens if a monitor calls `ap.write(item)` but no components (like scoreboards) are connected to the analysis port?**
   - Answer: **✅ Nothing happens. A `uvm_analysis_port` can have zero, one, or multiple subscribers. If there are no connections, the broadcast is safely ignored.**

4. **Why is it recommended to `clone()` an item before writing it to an analysis port if the subscriber might modify it?**
   - Answer: **✅ Because `write()` passes the transaction object *by reference*. If multiple subscribers receive the same reference and one modifies it, the other subscribers will see the changed data, leading to unpredictable bugs.**

5. **In the provided monitor TODO, how did you verify that a valid AXI write transaction had occurred on the bus?**
   - Answer: **✅ By checking that both `vif.awvalid == 1` and `vif.awready == 1` at the same positive edge of the clock, indicating a successful write address handshake.**

### Code Analysis:
Look at this code snippet from a monitor. What is wrong with it?
```systemverilog
virtual task run_phase(uvm_phase phase);
  forever begin
    @(posedge vif.clk);
    if (vif.awvalid && vif.awready) begin
      // ... gather data ...
      vif.bready <= 1'b1; // Signal we are ready for response
      // ...
      ap.write(item);
    end
  end
endtask
```

Your answer:
**✅ The monitor is DRIVING the `bready` signal (`vif.bready <= 1'b1;`). Monitors MUST be purely passive observers. Only drivers or active DUT components should drive interface signals. The monitor should only SAMPLE `bready`.**