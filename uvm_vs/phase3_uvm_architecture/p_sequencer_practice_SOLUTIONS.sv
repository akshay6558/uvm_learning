// Solution: m_sequencer vs p_sequencer
import uvm_pkg::*;
`include "uvm_macros.svh"

class my_sequencer extends uvm_sequencer;
  `uvm_component_utils(my_sequencer)

  int custom_timeout = 500;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction
endclass

class my_sequence extends uvm_sequence;
  `uvm_object_utils(my_sequence)

  `uvm_declare_p_sequencer(my_sequencer)

  function new(string name="my_sequence");
    super.new(name);
  endfunction

  task body();
    int timeout_val;

    // Accessing through p_sequencer
    timeout_val = p_sequencer.custom_timeout;

    `uvm_info("SEQ", $sformatf("Retrieved custom timeout: %0d", timeout_val), UVM_LOW)
  endtask
endclass
