// axi_agent.sv
// Practice File: UVM Agent (Active vs Passive)

class axi_agent extends uvm_agent;
  `uvm_component_utils(axi_agent)

  // TODO 1: Declare handles for axi_driver, axi_sequencer, and axi_monitor


  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 2: Construct the monitor unconditionally.


    // TODO 3: Check the 'is_active' variable (inherited from uvm_agent).
    // If it is UVM_ACTIVE, construct the driver and sequencer.


  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    // TODO 4: Check if is_active is UVM_ACTIVE.
    // If so, connect the driver's seq_item_port to the sequencer's seq_item_export.


  endfunction
endclass
