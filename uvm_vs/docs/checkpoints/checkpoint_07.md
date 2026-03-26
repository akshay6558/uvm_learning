# Checkpoint 07: Monitors and Analysis Ports

## Task 1: Understanding Monitors

### Question 1: What is the main difference between a monitor and a driver?
- Your answer:

### Question 2: Why do monitors use `uvm_analysis_port` instead of other communication methods?
- Your answer:

### Question 3: Should a monitor ever drive signals on a virtual interface? Why or why not?
- Your answer:

---

## Task 2: Implement a Monitor

### Requirement:
Complete the following code for a basic monitor.

```systemverilog
class my_basic_monitor extends uvm_monitor;
  `uvm_component_utils(my_basic_monitor)

  // TODO 1: Declare the analysis port


  virtual my_if vif;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 2: Instantiate the analysis port

  endfunction

  task run_phase(uvm_phase phase);
    my_transaction tr;
    forever begin
      @(posedge vif.clk);
      if (vif.valid) begin
        // TODO 3: Construct the transaction and broadcast it



      end
    end
  endtask
endclass
```

---

## Task 3: Best Practices

### Question 4: Why is it important to create a new transaction object (using `create`) inside the `forever` loop of the `run_phase` before broadcasting?
- Your answer:

---

When you have completed this checkpoint, review your answers against `checkpoint_07_SOLUTIONS.md`.