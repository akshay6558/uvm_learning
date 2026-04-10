// uvm_config_db_practice.sv
// Practice file for uvm_config_db and p_sequencer

import uvm_pkg::*;
`include "uvm_macros.svh"

// Dummy Interface
interface my_if;
  logic clk;
endinterface

// Configuration Object
class my_config extends uvm_object;
  `uvm_object_utils(my_config)
  int delay_cycles;

  function new(string name="my_config");
    super.new(name);
    delay_cycles = 5;
  endfunction
endclass

// Custom Sequencer
class my_sequencer extends uvm_sequencer#(uvm_sequence_item);
  `uvm_component_utils(my_sequencer)

  my_config cfg;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction
endclass

// Sequence using p_sequencer
class my_sequence extends uvm_sequence#(uvm_sequence_item);
  `uvm_object_utils(my_sequence)

  // TODO 1: Use the macro to declare p_sequencer of type 'my_sequencer'


  task body();
    // TODO 2: Access the 'delay_cycles' from the configuration object
    // located inside the sequencer. Print it out using `uvm_info.

  endtask
endclass

// Environment (Component)
class my_env extends uvm_env;
  `uvm_component_utils(my_env)

  virtual my_if vif;
  my_config cfg;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 3: Get the virtual interface from the uvm_config_db.
    // If it fails, throw a `uvm_fatal.


    // TODO 4: Get the configuration object 'cfg' from the uvm_config_db.

  endfunction
endclass

// Testbench Top
module tb_top;
  my_if vif();

  initial begin
    // TODO 5: Set the virtual interface into the uvm_config_db
    // so the environment can retrieve it.

  end
endmodule
