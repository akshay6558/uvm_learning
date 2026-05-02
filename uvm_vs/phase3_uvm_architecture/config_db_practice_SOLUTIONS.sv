// SOLUTION: UVM Config DB
import uvm_pkg::*;
`include "uvm_macros.svh"

class my_env extends uvm_env;
  `uvm_component_utils(my_env)

  int my_config_val;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    if(!uvm_config_db#(int)::get(this, "", "env_cfg", my_config_val))
      `uvm_error("CONFIG_ERR", "Failed to get env_cfg from config_db")
    else
      `uvm_info("CONFIG_GET", $sformatf("Got env_cfg value: %0d", my_config_val), UVM_LOW)
  endfunction
endclass

class my_test extends uvm_test;
  `uvm_component_utils(my_test)

  my_env env;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    uvm_config_db#(int)::set(this, "*env*", "env_cfg", 42);

    env = my_env::type_id::create("env", this);
  endfunction
endclass
