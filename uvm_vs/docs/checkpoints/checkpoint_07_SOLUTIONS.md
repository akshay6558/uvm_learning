# Checkpoint 7: Monitors and Analysis Ports - SOLUTIONS

## Questions

**Q1: What is the primary difference between a Driver and a Monitor?**
*Solution:* A driver actively drives signals onto the bus interface, whereas a monitor is purely passive; it only observes and reads signals from the interface without modifying them.

**Q2: Why do monitors use `uvm_analysis_port` instead of standard TLM ports (like put/get)?**
*Solution:* Analysis ports allow a publish-subscriber broadcast model. A monitor can broadcast transactions to zero, one, or many connected components (like scoreboards or coverage collectors) without needing to know who is listening. Standard ports are strictly point-to-point.

**Q3: Is the `write()` function of an analysis port blocking or non-blocking? Why is this important?**
*Solution:* It is non-blocking (executes in zero simulation time). This is crucial because the monitor must never be blocked or delayed by the components receiving the transaction; it must always be ready to capture the next event on the bus.

**Q4: In the build_phase of an active agent, both driver and monitor are created. In a passive agent, which components are created?**
*Solution:* In a passive agent, ONLY the monitor is created. The driver and sequencer are omitted.

---

## Code Practice
Identify the error in this monitor code:

```systemverilog
task run_phase(uvm_phase phase);
  axi_seq_item item;
  forever begin
    @(posedge vif.clk);
    if (vif.valid && vif.ready) begin
      item = new("item"); // ERROR 1
      item.addr = vif.addr;
      // ... pack data

      // Send to scoreboard
      ap.write(item);

      // Wait for scoreboard to process
      #10; // ERROR 2
    end
  end
endtask
```

**What is wrong with the code above (list two things)?**
1. *Solution:* `item = new("item");` bypasses the UVM factory. It should be `item = axi_seq_item::type_id::create("item");`.
2. *Solution:* `#10;` introduces an artificial delay. A monitor should never block or delay after broadcasting; it should immediately loop back to wait for the next clock edge so it doesn't miss bus activity.
