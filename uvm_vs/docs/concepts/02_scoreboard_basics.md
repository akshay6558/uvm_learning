# Concept 2: Scoreboard Basics

## What is a Scoreboard?

A `uvm_scoreboard` is a component used to check the data integrity of a device under test (DUT). It receives transactions from monitors and verifies that the output transactions match the expected values based on the input transactions.

### Key Points:
1. Extends `uvm_scoreboard`
2. Built during the `build_phase`
3. Exists throughout the entire simulation
4. Usually contains internal reference models or memory representations

## How it works:

1. **Receives Data:** It uses TLM (Transaction Level Modeling) Analysis Ports to receive transaction objects from monitors.
2. **Stores Data:** Often it has a way to store expected data (e.g., using associative arrays or queues).
3. **Compares Data:** When a relevant transaction arrives, it compares the received data against the expected data.
4. **Reports:** It uses `uvm_info`, `uvm_error`, or `uvm_fatal` to report the result of the comparison.

## Example Usage:

```systemverilog
class my_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(my_scoreboard)

  // Declare an analysis imp port to receive transactions
  uvm_analysis_imp #(my_transaction, my_scoreboard) item_export;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // Instantiate the port
    item_export = new("item_export", this);
  endfunction

  // Implement the write method required by uvm_analysis_imp
  virtual function void write(my_transaction t);
    // Comparison logic here
    if (t.data == expected_data)
      `uvm_info("SCBD", "Match!", UVM_LOW)
    else
      `uvm_error("SCBD", "Mismatch!")
  endfunction
endclass
```

## Subscriber

UVM also provides a convenience class called `uvm_subscriber`. It is a component that already includes a `uvm_analysis_export` named `analysis_export` and defines a pure virtual `write()` method. It is commonly used for implementing coverage collectors.
