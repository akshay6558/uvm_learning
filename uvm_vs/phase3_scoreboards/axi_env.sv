//==============================================================================
// File: axi_env.sv
// Description: AXI Environment - Connects Monitor to Scoreboard
// Author: [Your Name]
// Date: [Current Date]
//==============================================================================

class axi_env extends uvm_env;
  `uvm_component_utils(axi_env)

  //----------------------------------------------------------------------------
  // Components
  //----------------------------------------------------------------------------
  axi_agent      agent;       // Contains Monitor, Driver, Sequencer
  axi_scoreboard scoreboard;  // Receives and compares transactions

  //----------------------------------------------------------------------------
  // Constructor
  //----------------------------------------------------------------------------
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  //----------------------------------------------------------------------------
  // Build Phase: Create components
  //----------------------------------------------------------------------------
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // Create Agent
    agent = axi_agent::type_id::create("agent", this);

    // Create Scoreboard
    scoreboard = axi_scoreboard::type_id::create("scoreboard", this);

    `uvm_info(get_type_name(), "Environment Built", UVM_LOW)
  endfunction

  //----------------------------------------------------------------------------
  // TODO 3.1: Connect Phase
  // Connect the Monitor's Analysis Port to the Scoreboard's Analysis Export
  //
  // Hint: Use agent.monitor.port_name.connect(scoreboard.export_name);
  // Hint: Monitor's port is named 'ap'. Scoreboard's export is named 'item_collected_export'.
  //----------------------------------------------------------------------------
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    // YOUR CODE HERE

    `uvm_info(get_type_name(), "Environment Connected Monitor to Scoreboard", UVM_LOW)
  endfunction

endclass
