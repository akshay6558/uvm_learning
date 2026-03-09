//==============================================================================
// File: axi_slave_sequencer.sv
// Description: AXI Slave Sequencer
// Author: [Your Name]
// Date: January 16, 2026
//==============================================================================

class axi_slave_sequencer extends uvm_sequencer#(axi_slave_seq_item);
  `uvm_component_utils(axi_slave_sequencer)
  
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction
  
endclass
