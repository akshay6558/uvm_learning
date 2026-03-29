`include "uvm_macros.svh"
import uvm_pkg::*;

class axi_env extends uvm_env;
  `uvm_component_utils(axi_env)

  // Declare master agent, slave agent, and scoreboard components
  axi_master_agent master_agent;
  axi_slave_agent  slave_agent;
  axi_scoreboard   scoreboard;

  function new(string name = "axi_env", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // Instantiate components
    master_agent = axi_master_agent::type_id::create("master_agent", this);
    slave_agent  = axi_slave_agent::type_id::create("slave_agent", this);
    scoreboard   = axi_scoreboard::type_id::create("scoreboard", this);

    // Pass down configuration to make the master active and slave reactive
    uvm_config_db#(int)::set(this, "master_agent", "is_active", UVM_ACTIVE);
    uvm_config_db#(int)::set(this, "slave_agent", "is_active", UVM_ACTIVE);

  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    // TODO 3.1: Connect the master agent's monitor analysis port to the scoreboard's export.
    // Example: agent.monitor.port.connect(scoreboard.export);
    // Assume master_agent has a monitor handle named 'monitor', and that monitor has an 'item_collected_port'.
    // Also assume your scoreboard export is named 'item_collected_export'.


  endfunction

endclass
