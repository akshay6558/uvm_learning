//==============================================================================
// File: multi_agent_env_updated_SOLUTION.sv
// Description: Updated Environment connecting Scoreboard (SOLUTION)
//==============================================================================

class multi_agent_env extends uvm_env;

  // Components
  axi_agent      master_agent;
  axi_slave_agent slave1_agent;
  axi_slave_agent slave2_agent;

  // TODO 1: Declare the scoreboard handle
  // Hint: axi_scoreboard scoreboard;

  // SOLUTION
  axi_scoreboard scoreboard;

  `uvm_component_utils(multi_agent_env)

  function new(string name = "multi_agent_env", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // Create agents
    master_agent = axi_agent::type_id::create("master_agent", this);
    slave1_agent = axi_slave_agent::type_id::create("slave1_agent", this);
    slave2_agent = axi_slave_agent::type_id::create("slave2_agent", this);

    // TODO 2: Create the scoreboard
    // Hint: scoreboard = axi_scoreboard::type_id::create("scoreboard", this);

    // SOLUTION
    scoreboard = axi_scoreboard::type_id::create("scoreboard", this);

  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    // TODO 3: Connect the master agent's monitor analysis port to the scoreboard's export
    // Hint: master_agent.monitor.item_collected_port.connect(scoreboard.master_export);
    // Note: Assuming the monitor has an analysis port named item_collected_port

    // SOLUTION
    master_agent.monitor.item_collected_port.connect(scoreboard.master_export);

  endfunction

endclass
