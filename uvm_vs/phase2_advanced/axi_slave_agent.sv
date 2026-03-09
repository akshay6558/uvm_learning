//==============================================================================
// File: axi_slave_agent.sv
// Description: AXI Slave Agent - Contains slave sequencer, driver, monitor
// Author: [Your Name]
// Date: January 16, 2026
//==============================================================================

class axi_slave_agent extends uvm_agent;
  `uvm_component_utils(axi_slave_agent)
  
  //----------------------------------------------------------------------------
  // Components
  //----------------------------------------------------------------------------
  axi_slave_sequencer sequencer;
  axi_slave_driver    driver;
  // axi_slave_monitor   monitor;  // Would add in complete implementation
  
  
  //----------------------------------------------------------------------------
  // Constructor
  //----------------------------------------------------------------------------
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction
  
  
  //----------------------------------------------------------------------------
  // Build Phase
  //----------------------------------------------------------------------------
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    
    // Always create monitor
    // monitor = axi_slave_monitor::type_id::create("monitor", this);
    
    // Create sequencer and driver only if active
    if (get_is_active() == UVM_ACTIVE) begin
      sequencer = axi_slave_sequencer::type_id::create("sequencer", this);
      driver    = axi_slave_driver::type_id::create("driver", this);
    end
  endfunction
  
  
  //----------------------------------------------------------------------------
  // Connect Phase
  //----------------------------------------------------------------------------
  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    
    if (get_is_active() == UVM_ACTIVE) begin
      driver.seq_item_port.connect(sequencer.seq_item_export);
    end
  endfunction
  
endclass
