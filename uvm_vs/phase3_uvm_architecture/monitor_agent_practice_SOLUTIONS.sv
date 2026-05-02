// SOLUTION: Monitors and Agents
import uvm_pkg::*;
`include "uvm_macros.svh"

class my_transaction extends uvm_sequence_item;
  // Dummy transaction for practice
endclass

class my_monitor extends uvm_monitor;
  `uvm_component_utils(my_monitor)

  uvm_analysis_port#(my_transaction) ap;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    ap = new("ap", this);
  endfunction

  task run_phase(uvm_phase phase);
    my_transaction tr;
    // Simulate monitoring
    #10;
    tr = my_transaction::type_id::create("tr");
    ap.write(tr);
  endtask
endclass

class my_agent extends uvm_agent;
  `uvm_component_utils(my_agent)

  my_monitor mon;
  uvm_sequencer#(my_transaction) sqr;
  uvm_driver#(my_transaction) drv;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    mon = my_monitor::type_id::create("mon", this);

    if (get_is_active() == UVM_ACTIVE) begin
      sqr = uvm_sequencer#(my_transaction)::type_id::create("sqr", this);
      drv = uvm_driver#(my_transaction)::type_id::create("drv", this);
    end
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    if (get_is_active() == UVM_ACTIVE) begin
      drv.seq_item_port.connect(sqr.seq_item_export);
    end
  endfunction
endclass
