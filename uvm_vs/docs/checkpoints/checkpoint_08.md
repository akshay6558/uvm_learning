# Checkpoint 8: Scoreboards

## Task 1: Understanding Scoreboards

### Question 1: What is the primary role of a UVM Scoreboard?
- Your answer:

### Question 2: Why do scoreboards commonly use `uvm_tlm_analysis_fifo`?
- Your answer:

### Question 3: What are the two main logical parts of a scoreboard's run phase?
- Your answer:

---

## Task 2: Scoreboard Components

### Requirement:
You need to set up a scoreboard to receive transactions from a monitor.

### Your Implementation:

```systemverilog
class my_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(my_scoreboard)

  // TODO 1: Declare an analysis export (Transaction type: 'my_transaction')


  // TODO 2: Declare a TLM analysis FIFO


  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 3: Instantiate the export and FIFO


  endfunction

  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    // TODO 4: Connect the export to the FIFO

  endfunction

  virtual task run_phase(uvm_phase phase);
    my_transaction txn;
    forever begin
      // TODO 5: Retrieve a transaction from the FIFO

    end
  endtask
endclass
```

---

## Questions to Answer:

### 1. **What happens if the FIFO gets full?**
- Your answer:

### 2. **Why do we connect the export to the FIFO in the `connect_phase` and not the `build_phase`?**
- Your answer:
