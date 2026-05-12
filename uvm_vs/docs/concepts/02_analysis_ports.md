# Concept 2: Analysis Ports and TLM

## What is an Analysis Port?

An `uvm_analysis_port` is a specific type of TLM (Transaction Level Modeling) port used strictly for **broadcasting** transactions.

### Key Characteristics:
1. **1-to-N Connection:** One port can connect to zero, one, or multiple exports (listeners).
2. **Non-blocking:** Writing to an analysis port is instantaneous and does not block or wait for the receivers to process the data.
3. **Passive:** The component writing to the port does not know or care who (if anyone) is listening.

## Standard Use Case: The Monitor

Monitors observe signals on an interface, assemble them into transaction objects, and broadcast them out for other components to use (e.g., Scoreboards, Coverage Collectors).

```systemverilog
class my_monitor extends uvm_monitor;
  `uvm_component_utils(my_monitor)

  // 1. Declare the port
  uvm_analysis_port #(my_transaction) ap;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    // 2. Instantiate the port
    ap = new("ap", this);
  endfunction

  task run_phase(uvm_phase phase);
    my_transaction tr;
    forever begin
      // Observe interface...
      // Build transaction object 'tr'...

      // 3. Broadcast the transaction
      ap.write(tr);
    end
  endtask
endclass
```

## The Receiving End: uvm_subscriber / uvm_analysis_export

Components that need to receive data from an analysis port implement an `uvm_analysis_export` (often wrapped in a `uvm_analysis_imp`). The standard UVM way to receive these is by extending `uvm_subscriber`.

### The `write()` Function
Any component receiving data from an analysis port *must* implement a `write()` function. This function is called automatically whenever a connected analysis port executes `ap.write(tr)`.

```systemverilog
class my_coverage extends uvm_subscriber #(my_transaction);
  `uvm_component_utils(my_coverage)

  // Required implementation of write()
  virtual function void write(my_transaction t);
    // Sample coverage using the received transaction 't'
  endfunction
endclass
```
