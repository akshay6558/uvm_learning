# Checkpoint 7 Solutions: Monitor Implementation

## Task 1: Theory Questions

### Question 1: What is the primary difference between a driver and a monitor?
- **Solution:** A driver actively drives signals onto the virtual interface based on sequence items. A monitor passively observes the interface, converting pin-level activity back into sequence items. A driver is active; a monitor is passive.

### Question 2: Why shouldn't a monitor wait for `get_next_item()` like a driver does?
- **Solution:** `get_next_item()` is a handshake mechanism with a sequencer to request a new item to *drive*. A monitor doesn't drive anything and isn't connected to a sequencer. It generates items based purely on observing the interface.

### Question 3: What UVM mechanism is used by a monitor to send transactions to other components?
- **Solution:** The `uvm_analysis_port`. Monitors call `ap.write(item)` to broadcast observed transactions to any connected subscribers (like scoreboards or coverage collectors).

---

## Task 2: Code Analysis

Look at this faulty monitor implementation:

```systemverilog
task run_phase(uvm_phase phase);
  axi_seq_item item;
  forever begin
    @(posedge vif.clk);
    if (vif.awvalid) begin // Wait for address valid
      item = axi_seq_item::type_id::create("item");
      item.addr = vif.awaddr;

      @(posedge vif.clk);
      if (vif.wvalid) begin // Wait for data valid
        item.wdata = vif.wdata;
        ap.write(item);
      end
    end
  end
endtask
```

### Identify at least two bugs in the above AXI monitor logic:
1. **Solution:** It only checks `awvalid`, but the AXI address handshake requires both `awvalid` and `awready` to be high simultaneously.
2. **Solution:** It only checks `wvalid` on the very next clock cycle. The data phase (`wvalid` && `wready`) could happen many cycles later, or even on the same cycle as the address phase. The monitor would miss the data if it doesn't happen on exactly the next cycle.
3. **Bonus Bug:** It doesn't check for `wready` during the data phase. Data is only valid when both `wvalid` and `wready` are high.