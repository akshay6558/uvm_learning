# Checkpoint 7: Monitors and Analysis Ports

## Task: Evaluate understanding of passive observation and broadcasting

### Instructions:
Answer the following questions based on your work in `axi_monitor.sv`.

### Questions to Answer:

1. **Why do monitors sample signals instead of driving them?**
   - Answer:

2. **Is the `write()` method of a `uvm_analysis_port` blocking or non-blocking? What does this mean for the monitor?**
   - Answer:

3. **What happens if a monitor calls `ap.write(item)` but no components (like scoreboards) are connected to the analysis port?**
   - Answer:

4. **Why is it recommended to `clone()` an item before writing it to an analysis port if the subscriber might modify it?**
   - Answer:

5. **In the provided monitor TODO, how did you verify that a valid AXI write transaction had occurred on the bus?**
   - Answer:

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
