// config_db_practice.sv
// Practice File: uvm_config_db

module test_config_db;
  import uvm_pkg::*;
  `include "uvm_macros.svh"

  // A simple configuration object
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

      // TODO 2: Get the "agent_config" object from the uvm_config_db.
      // If it fails, throw a fatal error.


    endfunction
  endclass

  initial begin
    agent_config cfg_obj;

    // TODO 1: Construct the agent_config object, set its values,
    // and store it in the uvm_config_db so the env can see it.


    // run_test(); // This would start the UVM phases
  end

endmodule
