// UVM Config DB Practice

import uvm_pkg::*;
`include "uvm_macros.svh"

// Define a simple configuration object
class agent_config extends uvm_object;
  `uvm_object_utils(agent_config)

  bit is_active;
  int id;

  function new(string name="agent_config");
    super.new(name);
  endfunction
endclass

// ==========================================
// TEST CLASS (Sets Configuration)
// ==========================================
class my_test extends uvm_test;
  `uvm_component_utils(my_test)

  agent_config cfg;

  function new(string name="my_test", uvm_component parent=null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // Create config object
    cfg = agent_config::type_id::create("cfg");
    cfg.is_active = 1;
    cfg.id = 42;

    // TODO 1: Use uvm_config_db to SET the 'cfg' object.
    // - Type: agent_config
    // - Context: this
    // - Path: "env.agent"
    // - Field Name: "my_agent_cfg"
    // - Value: cfg


  endfunction
endclass

// ==========================================
// AGENT CLASS (Gets Configuration)
// ==========================================
class my_agent extends uvm_agent;
  `uvm_component_utils(my_agent)

  agent_config m_cfg;

  function new(string name="my_agent", uvm_component parent=null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 2: Use uvm_config_db to GET the configuration object.
    // - Type: agent_config
    // - Context: this
    // - Path: "" (empty string, as we are already at the destination)
    // - Field Name: "my_agent_cfg"
    // - Reference: m_cfg
    // Wrap this in an 'if(!...)' block to throw a `uvm_fatal error if the get fails.


  endfunction

  function void end_of_elaboration_phase(uvm_phase phase);
    super.end_of_elaboration_phase(phase);
    // TODO 3: Print the value of m_cfg.id using `uvm_info to verify it was received.

  endfunction
endclass
