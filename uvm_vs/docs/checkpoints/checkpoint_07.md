# Checkpoint 7: Monitors and Analysis Ports

## Questions

**Q1: What is the primary difference between a Driver and a Monitor?**
*Answer here*

**Q2: Why do monitors use `uvm_analysis_port` instead of standard TLM ports (like put/get)?**
*Answer here*

**Q3: Is the `write()` function of an analysis port blocking or non-blocking? Why is this important?**
*Answer here*

**Q4: In the build_phase of an active agent, both driver and monitor are created. In a passive agent, which components are created?**
*Answer here*

---

## Code Practice
Identify the error in this monitor code:

```systemverilog
task run_phase(uvm_phase phase);
  axi_seq_item item;
  forever begin
    @(posedge vif.clk);
    if (vif.valid && vif.ready) begin
      item = new("item");
      item.addr = vif.addr;
      // ... pack data

      // Send to scoreboard
      ap.write(item);

      // Wait for scoreboard to process
      #10;
    end
  end
endtask
```

**What is wrong with the code above (list two things)?**
1.
2.
