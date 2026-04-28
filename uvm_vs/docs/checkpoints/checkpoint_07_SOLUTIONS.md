# Checkpoint 7 Solutions: Monitors and Analysis Ports

## Task 1: Understanding Monitors

### Question 1: What is the primary function of a UVM Monitor?
**Answer:** The primary function of a UVM Monitor is to passively observe signal activity on a virtual interface, assemble this activity into transaction-level objects, and broadcast those objects to other components in the testbench via analysis ports.

### Question 2: Why must a monitor be a purely passive component?
**Answer:** A monitor must be passive because its job is strictly to observe and report what is actually happening on the bus, not to influence it. If a monitor drove signals, it would interfere with the DUT or the driver, causing contention or masking bugs.

### Question 3: How does a monitor differ from a driver?
**Answer:**
- A **Driver** receives transactions from a sequencer and translates them into physical pin wiggles to drive stimulus into the DUT. It is an *active* component.
- A **Monitor** observes physical pin wiggles from the DUT, translates them into transactions, and broadcasts them. It is a *passive* component.

---

## Task 2: Analysis Ports

### Your Implementation:

```systemverilog
class my_custom_monitor extends uvm_monitor;
  `uvm_component_utils(my_custom_monitor)

  // SOLUTION 1: Declare the analysis port
  uvm_analysis_port #(my_transaction) item_collected_port;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // SOLUTION 2: Instantiate the analysis port
    item_collected_port = new("item_collected_port", this);
  endfunction

  virtual task run_phase(uvm_phase phase);
    my_transaction txn;
    forever begin
      // ... transaction sampled ...

      // SOLUTION 3: Broadcast the transaction
      item_collected_port.write(txn);
    end
  endtask
endclass
```

---

## Questions to Answer:

### 1. **What happens if nothing is connected to an analysis port when `write()` is called?**
**Answer:** Nothing happens. The transaction is safely dropped/ignored. It does not cause an error or crash.

### 2. **Can an analysis port connect to more than one destination?**
**Answer:** Yes, a single analysis port can connect to zero, one, or multiple analysis exports. This is the "broadcast" nature of the port.

### 3. **Is the `write()` call on an analysis port blocking or non-blocking?**
**Answer:** It is strictly **non-blocking** (a function, not a task). It executes in zero simulation time and immediately returns control to the caller (the monitor).
