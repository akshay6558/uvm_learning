# Checkpoint 07 Solutions: Monitors and Analysis Ports

## Task 1: Understanding Monitors

### Question 1: What is the main difference between a monitor and a driver?
- **Solution:** A monitor passively observes signals and converts them into transactions sent to the testbench. A driver actively drives signals onto the interface based on transactions received from the sequencer.

### Question 2: Why do monitors use `uvm_analysis_port` instead of other communication methods?
- **Solution:** `uvm_analysis_port` provides a one-to-many, non-blocking broadcast mechanism. It decouples the monitor from its subscribers (like scoreboards or coverage collectors) so the monitor doesn't need to know who is listening, and `write()` returns immediately without consuming time.

### Question 3: Should a monitor ever drive signals on a virtual interface? Why or why not?
- **Solution:** No, a monitor should never drive signals. Its role is strictly passive observation. Driving signals from a monitor would cause contention and race conditions with the driver, violating separation of concerns.

---

## Task 2: Implement a Monitor

### Solution:

```systemverilog
class my_basic_monitor extends uvm_monitor;
  `uvm_component_utils(my_basic_monitor)

  // TODO 1: Declare the analysis port
  uvm_analysis_port #(my_transaction) ap;

  virtual my_if vif;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 2: Instantiate the analysis port
    ap = new("ap", this);
  endfunction

  task run_phase(uvm_phase phase);
    my_transaction tr;
    forever begin
      @(posedge vif.clk);
      if (vif.valid) begin
        // TODO 3: Construct the transaction and broadcast it
        tr = my_transaction::type_id::create("tr");
        tr.data = vif.data; // Sample data
        ap.write(tr);       // Broadcast
      end
    end
  endtask
endclass
```

---

## Task 3: Best Practices

### Question 4: Why is it important to create a new transaction object (using `create`) inside the `forever` loop of the `run_phase` before broadcasting?
- **Solution:** If you don't create a new object, you will reuse the same handle. Because `uvm_analysis_port` passes handles (references) and not values, subsequent modifications to that object by the monitor will overwrite the data that subscribers might still be processing or holding in a FIFO, leading to incorrect behavior. Creating a new object ensures each broadcast is independent.