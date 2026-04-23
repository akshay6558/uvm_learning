# Checkpoint 7: Monitor Implementation

## Task 1: Theory Questions

### Question 1: What is the primary difference between a driver and a monitor?
- Your answer:

### Question 2: Why shouldn't a monitor wait for `get_next_item()` like a driver does?
- Your answer:

### Question 3: What UVM mechanism is used by a monitor to send transactions to other components?
- Your answer:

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
1. Your answer:
2. Your answer:

---

## Task 3: Implementation

Complete the `axi_monitor.sv` file in the `phase3_scoreboards` directory by filling in all the `TODO` sections.

Once finished, review your code against `axi_monitor_SOLUTIONS.sv`.