// ==============================================================================
// UVM Config DB Practice - SOLUTIONS
// ==============================================================================
import uvm_pkg::*;
`include "uvm_macros.svh"

// Configuration object
class my_agent_config extends uvm_object;
  `uvm_object_utils(my_agent_config)

  uvm_active_passive_enum is_active = UVM_ACTIVE;
  int id = 0;

  function new(string name = "my_agent_config");
    super.new(name);
  endfunction
endclass

class my_test extends uvm_test;
  `uvm_component_utils(my_test)

  my_agent_config cfg;

  function new(string name = "my_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    cfg = my_agent_config::type_id::create("cfg");
    cfg.id = 42;
    cfg.is_active = UVM_PASSIVE;

    // TODO 1: Use uvm_config_db to set 'cfg' for the agent ("env.agent")
    // Note: The field name should be "agent_cfg"
    uvm_config_db#(my_agent_config)::set(this, "env.agent", "agent_cfg", cfg);
  endfunction
endclass

class my_agent extends uvm_agent;
  `uvm_component_utils(my_agent)

  my_agent_config cfg;

  function new(string name = "my_agent", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 2: Use uvm_config_db to get "agent_cfg" into 'cfg'
    // If it fails, raise a UVM_FATAL error.
    if (!uvm_config_db#(my_agent_config)::get(this, "", "agent_cfg", cfg)) begin
      `uvm_fatal("NO_CFG", "Failed to get agent_cfg from config_db")
    end

    is_active = cfg.is_active; // Set the uvm_agent built-in is_active field
  endfunction
endclass
