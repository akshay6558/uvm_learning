# Checkpoint 08: Scoreboards & Data Checking (SOLUTIONS)

## Task 1: Understanding Scoreboard Concepts

### Question 1: What are the two primary streams of data a scoreboard typically receives?
- **Answer:** Actual data (from the DUT monitor) and Expected data (from a reference model, predictor, or sometimes directly from the sequence stimulus).

### Question 2: Why do scoreboards commonly use `uvm_tlm_analysis_fifo` instead of directly implementing `uvm_analysis_export` and providing a `write()` function?
- **Answer:** Because the export's `write()` function must be non-blocking. A scoreboard usually needs to compare data later when a full "expected" and "actual" pair exists. A `uvm_tlm_analysis_fifo` automatically implements the non-blocking `write()` to store the item safely, providing a separate blocking `get()` method so the scoreboard's `run_phase` thread can wait for data at its own pace.

---

## Task 2: Implementing Scoreboard FIFOs

### Requirement:
You are building a scoreboard for an ALU. It needs to receive `alu_txn` from the predictor (expected) and the DUT monitor (actual).

### Your Implementation:
```systemverilog
class alu_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(alu_scoreboard)

  // TODO 1: Declare the two FIFOs
  // SOLUTION:
  uvm_tlm_analysis_fifo #(alu_txn) expected_fifo;
  uvm_tlm_analysis_fifo #(alu_txn) actual_fifo;


  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 2: Create the two FIFO instances
    // SOLUTION:
    expected_fifo = new("expected_fifo", this);
    actual_fifo = new("actual_fifo", this);

  endfunction

  // ... (run_phase omitted) ...
endclass
```

---

## Task 3: The Comparison Loop

### Requirement:
In the `run_phase` of the `alu_scoreboard`, implement the loop that retrieves items from both FIFOs and compares them using the built-in `compare()` method.

### Your Implementation:
```systemverilog
virtual task run_phase(uvm_phase phase);
  alu_txn expected_txn, actual_txn;

  forever begin
    // TODO 1: Get the expected transaction from its FIFO
    // SOLUTION:
    expected_fifo.get(expected_txn);

    // TODO 2: Get the actual transaction from its FIFO
    // SOLUTION:
    actual_fifo.get(actual_txn);

    // TODO 3: Compare them and print UVM_INFO for match, UVM_ERROR for mismatch
    // SOLUTION:
    if (expected_txn.compare(actual_txn)) begin
      `uvm_info("ALU_SCB", "MATCH! Data is correct.", UVM_LOW)
    end else begin
      `uvm_error("ALU_SCB", $sformatf("MISMATCH! Expected: %s, Actual: %s",
                                       expected_txn.convert2string(),
                                       actual_txn.convert2string()))
    end

  end
endtask
```

---

## Task 4: Environment Connections

### Requirement:
In the `connect_phase` of your environment, connect the monitor and predictor analysis ports to the scoreboard's FIFO exports. Assume the following instances exist in the environment:
- `alu_monitor monitor;`
- `alu_predictor predictor;`
- `alu_scoreboard scoreboard;`

Assume the monitor has an analysis port named `ap`, and the predictor has an analysis port named `pred_ap`.

### Your Implementation:
```systemverilog
function void connect_phase(uvm_phase phase);
  super.connect_phase(phase);

  // TODO 1: Connect monitor's ap to scoreboard's actual_fifo
  // SOLUTION:
  monitor.ap.connect(scoreboard.actual_fifo.analysis_export);

  // TODO 2: Connect predictor's pred_ap to scoreboard's expected_fifo
  // SOLUTION:
  predictor.pred_ap.connect(scoreboard.expected_fifo.analysis_export);

endfunction
```

---

## Verification Questions:

### 1. **In what UVM phase must TLM connections between components be made, and why?**
- **Answer:** In the `connect_phase`. Connections must happen after all components have been instantiated in the `build_phase`. Attempting to connect components before they (or their internal FIFOs) are created will result in a fatal null object access error.

### 2. **If the DUT is very slow, the monitor might not broadcast the `actual_txn` for several clock cycles. How does the scoreboard's `run_phase` handle this delay when trying to compare?**
- **Answer:** The `.get()` method on a `uvm_tlm_analysis_fifo` is blocking. When the scoreboard calls `actual_fifo.get(actual_txn)`, the execution thread suspends and waits patiently at that line until an item is finally written to the FIFO by the monitor.
