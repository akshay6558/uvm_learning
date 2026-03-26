# Checkpoint 08: Scoreboards & Data Checking

## Task 1: Understanding Scoreboard Concepts

### Question 1: What are the two primary streams of data a scoreboard typically receives?
- Your answer:

### Question 2: Why do scoreboards commonly use `uvm_tlm_analysis_fifo` instead of directly implementing `uvm_analysis_export` and providing a `write()` function?
- Your answer:

---

## Task 2: Implementing Scoreboard FIFOs

### Requirement:
You are building a scoreboard for an ALU. It needs to receive `alu_txn` from the predictor (expected) and the DUT monitor (actual).

### Your Implementation:
```systemverilog
class alu_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(alu_scoreboard)

  // TODO 1: Declare the two FIFOs
  // YOUR CODE HERE:


  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 2: Create the two FIFO instances
    // YOUR CODE HERE:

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
    // YOUR CODE HERE:

    // TODO 2: Get the actual transaction from its FIFO
    // YOUR CODE HERE:

    // TODO 3: Compare them and print UVM_INFO for match, UVM_ERROR for mismatch
    // YOUR CODE HERE:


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
  // YOUR CODE HERE:


  // TODO 2: Connect predictor's pred_ap to scoreboard's expected_fifo
  // YOUR CODE HERE:


endfunction
```

---

## Verification Questions:

### 1. **In what UVM phase must TLM connections between components be made, and why?**
- Your answer:

### 2. **If the DUT is very slow, the monitor might not broadcast the `actual_txn` for several clock cycles. How does the scoreboard's `run_phase` handle this delay when trying to compare?**
- Your answer:
