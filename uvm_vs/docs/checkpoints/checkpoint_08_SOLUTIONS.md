# Checkpoint 8 Solutions: Scoreboards

## Task 1: Understanding Scoreboards

### Question 1: What is the primary role of a UVM Scoreboard?
**Answer:** The primary role of a scoreboard is to verify the functional correctness of the DUT. It does this by receiving actual output transactions, computing expected output transactions (using a predictor/reference model), and comparing the two.

### Question 2: Why do scoreboards commonly use `uvm_tlm_analysis_fifo`?
**Answer:** A `uvm_tlm_analysis_fifo` is used because transactions can arrive from monitors asynchronously or in bursts. The FIFO buffers these incoming transactions so the scoreboard can process them sequentially at its own pace in the `run_phase`, preventing dropped data if the scoreboard is busy.

### Question 3: What are the two main logical parts of a scoreboard's run phase?
**Answer:**
1. **Prediction:** Calculating the expected response based on the input stimulus.
2. **Comparison:** Checking the expected response against the actual response received from the DUT and reporting a pass or fail.

---

## Task 2: Scoreboard Components

### Your Implementation:

```systemverilog
class my_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(my_scoreboard)

  // SOLUTION 1: Declare an analysis export
  uvm_analysis_export #(my_transaction) mon_export;

  // SOLUTION 2: Declare a TLM analysis FIFO
  uvm_tlm_analysis_fifo #(my_transaction) mon_fifo;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // SOLUTION 3: Instantiate the export and FIFO
    mon_export = new("mon_export", this);
    mon_fifo = new("mon_fifo", this);
  endfunction

  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    // SOLUTION 4: Connect the export to the FIFO
    mon_export.connect(mon_fifo.analysis_export);
  endfunction

  virtual task run_phase(uvm_phase phase);
    my_transaction txn;
    forever begin
      // SOLUTION 5: Retrieve a transaction from the FIFO
      mon_fifo.get(txn);
    end
  endtask
endclass
```

---

## Questions to Answer:

### 1. **What happens if the FIFO gets full?**
**Answer:** By default, `uvm_tlm_analysis_fifo` has an unbounded size (infinite depth), so it theoretically never gets full unless you run out of simulator memory. If you explicitly set a depth and it gets full, incoming `write()` calls will fail to put new items into the FIFO, and those transactions will be dropped/lost.

### 2. **Why do we connect the export to the FIFO in the `connect_phase` and not the `build_phase`?**
**Answer:** In UVM, the `build_phase` executes top-down and is strictly for creating/instantiating components. The `connect_phase` executes bottom-up and is strictly for making connections between already instantiated components. Connecting in the `build_phase` could cause null-pointer errors if the target component hasn't been instantiated yet.
