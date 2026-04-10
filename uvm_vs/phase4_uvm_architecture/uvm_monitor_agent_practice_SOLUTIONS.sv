// uvm_monitor_agent_practice_SOLUTIONS.sv
// Solution file for Monitors and Agents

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
  uvm_analysis_port#(my_txn) ap;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 2: Instantiate the analysis port
    ap = new("ap", this);
  endfunction

  task run_phase(uvm_phase phase);
    my_txn txn;
    // Simulate observing data
    #10;
    txn = my_txn::type_id::create("txn");
    txn.data = 42;

    // TODO 3: Write the transaction to the analysis port
    ap.write(txn);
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
    if (is_active == UVM_ACTIVE) begin
      drv = uvm_driver#(my_txn)::type_id::create("drv", this);
      sqr = uvm_sequencer#(my_txn)::type_id::create("sqr", this);
    end
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    // TODO 5: Write an if-statement to connect the driver's seq_item_port
    // to the sequencer's seq_item_export ONLY if the agent is active.
    if (is_active == UVM_ACTIVE) begin
      drv.seq_item_port.connect(sqr.seq_item_export);
    end
  endfunction
endclass
