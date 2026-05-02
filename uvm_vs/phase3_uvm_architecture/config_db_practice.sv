// Practice: UVM Config DB
// Follow the TODOs to complete the implementation.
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

    // TODO 1: Use uvm_config_db to get an integer named "env_cfg"
    // and assign it to my_config_val. Add an error message if it fails.
    // ...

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

    // TODO 2: Use uvm_config_db to set an integer named "env_cfg" to 42
    // targeting the env component ("*env*").
    // ...

    env = my_env::type_id::create("env", this);
  endfunction
endclass
