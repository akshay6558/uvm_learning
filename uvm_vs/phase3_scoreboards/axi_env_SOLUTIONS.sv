//==============================================================================
// File: axi_env_SOLUTIONS.sv
// Description: AXI Environment - Solutions for Phase 3
//==============================================================================

class axi_env extends uvm_env;
  `uvm_component_utils(axi_env)

  axi_agent      agent;
  axi_scoreboard scoreboard;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    agent = axi_agent::type_id::create("agent", this);
    scoreboard = axi_scoreboard::type_id::create("scoreboard", this);

    `uvm_info(get_type_name(), "Environment Built", UVM_LOW)
  endfunction

  // TODO 3.1 SOLUTION: Connect Phase
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    // Connect Monitor AP to Scoreboard Analysis Export
    agent.monitor.ap.connect(scoreboard.item_collected_export);

    `uvm_info(get_type_name(), "Environment Connected Monitor to Scoreboard", UVM_LOW)
  endfunction

endclass
