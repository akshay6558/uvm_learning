// UVM Config DB Practice Solutions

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

    // TODO 1: SET Configuration
    uvm_config_db#(agent_config)::set(this, "env.agent", "my_agent_cfg", cfg);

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

    // TODO 2: GET Configuration
    if (!uvm_config_db#(agent_config)::get(this, "", "my_agent_cfg", m_cfg)) begin
      `uvm_fatal("NO_CFG", "Failed to get agent_config from config_db!")
    end

  endfunction

  function void end_of_elaboration_phase(uvm_phase phase);
    super.end_of_elaboration_phase(phase);
    // TODO 3: Verify Reception
    if (m_cfg != null) begin
      `uvm_info("CFG_CHECK", $sformatf("Successfully received config. ID: %0d", m_cfg.id), UVM_LOW)
    end
  endfunction
endclass
