// uvm_monitor_agent_practice.sv
// Practice file for Monitors and Agents

import uvm_pkg::*;
`include "uvm_macros.svh"

class my_txn extends uvm_sequence_item;
  `uvm_object_utils(my_txn)
  int data;
  function new(string name="my_txn"); super.new(name); endfunction
endclass

// ==========================================
// Monitor
// ==========================================
class my_monitor extends uvm_monitor;
  `uvm_component_utils(my_monitor)

  // TODO 1: Declare an analysis port named 'ap' that broadcasts 'my_txn'


  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 2: Instantiate the analysis port

  endfunction

  task run_phase(uvm_phase phase);
    my_txn txn;
    // Simulate observing data
    #10;
    txn = my_txn::type_id::create("txn");
    txn.data = 42;

    // TODO 3: Write the transaction to the analysis port

  endtask
endclass

// ==========================================
// Agent
// ==========================================
class my_agent extends uvm_agent;
  `uvm_component_utils(my_agent)

  // Agent configuration variable
  uvm_active_passive_enum is_active = UVM_ACTIVE;

  my_monitor    mon;
  // Assume driver and sequencer exist
  uvm_driver#(my_txn)    drv;
  uvm_sequencer#(my_txn) sqr;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // The monitor is ALWAYS built, regardless of active/passive
    mon = my_monitor::type_id::create("mon", this);

    // TODO 4: Write an if-statement that only builds the driver and sequencer
    // if 'is_active' is set to UVM_ACTIVE.


  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    // TODO 5: Write an if-statement to connect the driver's seq_item_port
    // to the sequencer's seq_item_export ONLY if the agent is active.

  endfunction
endclass
