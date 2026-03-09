//==============================================================================
// File: multi_agent_env.sv  
// Description: Environment with Multiple Agents (Master + Slaves)
// Author: [Your Name]
// Date: January 16, 2026
//==============================================================================

class multi_agent_env extends uvm_env;
  `uvm_component_utils(multi_agent_env)
  
  //----------------------------------------------------------------------------
  // Agents
  //----------------------------------------------------------------------------
  axi_agent       master_agent;  // From Phase 1
  axi_slave_agent slave1_agent;  // New in Phase 2
  axi_slave_agent slave2_agent;  // New in Phase 2
  
  
  //----------------------------------------------------------------------------
  // Constructor
  //----------------------------------------------------------------------------
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction
  
  
  //----------------------------------------------------------------------------
  // Build Phase: Create all agents
  //----------------------------------------------------------------------------
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    
    // Create master agent (active - generates traffic)
    master_agent = axi_agent::type_id::create("master_agent", this);
    
    // Create slave agents (active - respond to master)
    slave1_agent = axi_slave_agent::type_id::create("slave1_agent", this);
    slave2_agent = axi_slave_agent::type_id::create("slave2_agent", this);
    
    `uvm_info(get_type_name(), "Multi-agent environment created", UVM_LOW)
  endfunction
  
  
  //----------------------------------------------------------------------------
  // Connect Phase: Connect agents if needed
  //----------------------------------------------------------------------------
  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    // In real testbench: Connect monitors to scoreboards, coverage, etc.

  endfunction
  
  
  //----------------------------------------------------------------------------
  // End of Elaboration: Print topology
  //----------------------------------------------------------------------------
  virtual function void end_of_elaboration_phase(uvm_phase phase);
    super.end_of_elaboration_phase(phase);
    `uvm_info(get_type_name(), "\n" + this.sprint(), UVM_LOW)
  endfunction
  
endclass

//==============================================================================
// ENVIRONMENT HIERARCHY
//==============================================================================
//
// multi_agent_env
// ├── master_agent (ACTIVE)
// │   ├── sequencer
// │   ├── driver
// │   └── monitor
// ├── slave1_agent (ACTIVE)
// │   ├── sequencer
// │   ├── driver
// │   └── monitor
// └── slave2_agent (ACTIVE)
//     ├── sequencer
//     ├── driver
//     └── monitor
//
//==============================================================================
