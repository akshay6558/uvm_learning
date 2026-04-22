// config_db_practice_SOLUTIONS.sv
// Solution File: uvm_config_db

module test_config_db;
  import uvm_pkg::*;
  `include "uvm_macros.svh"

  class agent_config extends uvm_object;
    `uvm_object_utils(agent_config)
    int agent_id;
    bit has_coverage;

    function new(string name="agent_config");
      super.new(name);
    endfunction
  endclass

  class my_env extends uvm_env;
    `uvm_component_utils(my_env)

    agent_config cfg;

    function new(string name, uvm_component parent);
      super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
      super.build_phase(phase);

      // Solution 2
      if (!uvm_config_db#(agent_config)::get(this, "", "agent_cfg", cfg)) begin
        `uvm_fatal("NOCFG", "Could not get agent_config from config_db!")
      end
    endfunction
  endclass

  initial begin
    agent_config cfg_obj;

    // Solution 1
    cfg_obj = new("cfg_obj");
    cfg_obj.agent_id = 42;
    cfg_obj.has_coverage = 1;

    uvm_config_db#(agent_config)::set(null, "uvm_test_top.*", "agent_cfg", cfg_obj);

  end

endmodule
