// Practice: Monitors and Agents
// Follow the TODOs to complete the implementation.
import uvm_pkg::*;
`include "uvm_macros.svh"

class my_transaction extends uvm_sequence_item;
  // Dummy transaction for practice
endclass

class my_monitor extends uvm_monitor;
  `uvm_component_utils(my_monitor)

  // TODO 1: Declare an analysis port named 'ap' to broadcast my_transaction objects.
  // ...

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 2: Instantiate the analysis port.
    // ...
  endfunction

  task run_phase(uvm_phase phase);
    my_transaction tr;
    // Simulate monitoring
    #10;
    tr = my_transaction::type_id::create("tr");
    // TODO 3: Write the transaction to the analysis port.
    // ...
  endtask
endclass

class my_agent extends uvm_agent;
  `uvm_component_utils(my_agent)

  // TODO 4: Declare handles for the monitor, sequencer, and driver.
  // (Assume uvm_sequencer and uvm_driver are used generically here)
  // ...

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 5: Create the monitor.
    // ...

    // TODO 6: Check is_active(). If UVM_ACTIVE, create the sequencer and driver.
    // ...
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    // TODO 7: If UVM_ACTIVE, connect the driver's seq_item_port to the sequencer's seq_item_export.
    // ...
  endfunction
endclass
