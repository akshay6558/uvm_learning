# Checkpoint 7: Monitors and Analysis Ports

## Task 1: Understanding Monitors

### Question 1: What is the primary function of a UVM Monitor?
- Your answer:

### Question 2: Why must a monitor be a purely passive component?
- Your answer:

### Question 3: How does a monitor differ from a driver?
- Your answer:

---

## Task 2: Analysis Ports

### Requirement:
You need to broadcast a sampled transaction to multiple other testbench components.

### Your Implementation:

```systemverilog
class my_custom_monitor extends uvm_monitor;
  `uvm_component_utils(my_custom_monitor)

  // TODO 1: Declare the analysis port (Transaction type: 'my_transaction')


  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 2: Instantiate the analysis port

  endfunction

  virtual task run_phase(uvm_phase phase);
    my_transaction txn;
    forever begin
      // ... transaction sampled ...

      // TODO 3: Broadcast the transaction

    end
  endtask
endclass
```

---

## Questions to Answer:

### 1. **What happens if nothing is connected to an analysis port when `write()` is called?**
- Your answer:

### 2. **Can an analysis port connect to more than one destination?**
- Your answer:

### 3. **Is the `write()` call on an analysis port blocking or non-blocking?**
- Your answer:
