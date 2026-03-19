# Checkpoint 7 Solutions: Scoreboard Basics

## Task 1: Understanding the Role of the Scoreboard

### Question 1: What is the primary function of a scoreboard in UVM?
**Answer:** The primary function of a scoreboard is to check if the Design Under Test (DUT) behaves correctly by comparing actual outputs from the DUT against expected outputs from a reference model (predictor). It flags mismatches as errors.

### Question 2: Is the scoreboard an active or passive component? Why?
**Answer:** The scoreboard is a **passive** component. It never drives signals or generates stimulus. It only observes the traffic on the interfaces via monitors and checks the results.

---

## Task 2: Implement Scoreboard Port Connections

```systemverilog
class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // ✅ SOLUTION: Declare analysis exports
  uvm_analysis_export #(axi_seq_item) act_export;
  uvm_analysis_export #(axi_seq_item) exp_export;

  // ✅ SOLUTION: Declare TLM FIFOs
  uvm_tlm_analysis_fifo #(axi_seq_item) act_fifo;
  uvm_tlm_analysis_fifo #(axi_seq_item) exp_fifo;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // ✅ SOLUTION: Instantiate TLM FIFOs and exports
    act_export = new("act_export", this);
    exp_export = new("exp_export", this);
    act_fifo = new("act_fifo", this);
    exp_fifo = new("exp_fifo", this);
  endfunction

  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    // ✅ SOLUTION: Connect exports to FIFOs
    act_export.connect(act_fifo.analysis_export);
    exp_export.connect(exp_fifo.analysis_export);
  endfunction
endclass
```

---

## Task 3: Scoreboard Data Flow Questions

### 1. **Why do we use `uvm_tlm_analysis_fifo` instead of directly connecting analysis ports to a `write()` function?**
**Answer:** A `uvm_tlm_analysis_fifo` decouples the producer (monitor/predictor) from the consumer (scoreboard). If the scoreboard takes time to process comparisons, the FIFO prevents it from blocking the monitor. It also allows the scoreboard to safely handle transactions arriving at different times (e.g., expected data arrives before actual data).

### 2. **In what phase is the `connect_phase` called, and what is its purpose?**
**Answer:** The `connect_phase` runs after the `build_phase`. Its purpose is to connect UVM TLM ports, exports, and implementation ports between components that have been created during the `build_phase`.

### 3. **If `act_fifo.get(txn)` is called when the FIFO is empty, what happens?**
**Answer:** The `get()` task is blocking. It will wait (suspend execution) until a transaction becomes available in the FIFO.

---

## Task 4: Simple Comparison Logic

```systemverilog
// Inside the scoreboard class:
virtual task run_phase(uvm_phase phase);
  axi_seq_item act_txn, exp_txn;

  // ✅ SOLUTION: Use an infinite loop
  forever begin
    // Retrieve transactions (blocking)
    exp_fifo.get(exp_txn);
    act_fifo.get(act_txn);

    // Compare and report
    if (!act_txn.compare(exp_txn)) begin
      `uvm_error("SCBD", $sformatf("Mismatch! Expected: %s, Actual: %s", exp_txn.convert2string(), act_txn.convert2string()))
    end else begin
      `uvm_info("SCBD", "Match successful!", UVM_HIGH)
    end
  end
endtask
```

---

## Integration Questions:

### 1. **How is the scoreboard connected to the monitor in the environment (`env`) class?**
```systemverilog
// Example of connecting agent's monitor to scoreboard in env:
// ✅ SOLUTION:
virtual function void connect_phase(uvm_phase phase);
  super.connect_phase(phase);
  master_agent.monitor.analysis_port.connect(scoreboard.exp_export);
  slave_agent.monitor.analysis_port.connect(scoreboard.act_export);
endfunction
```

### 2. **What would happen if the reference model was faster than the DUT and produced more expected transactions?**
**Answer:** The expected transactions would buffer in the `exp_fifo`. The `run_phase` loop would block at `act_fifo.get()` waiting for the DUT to produce the actual response. As long as the FIFO doesn't overflow (its default size is usually infinite/unbounded in UVM unless constrained), it operates correctly by queuing expected results until the slower DUT catches up.