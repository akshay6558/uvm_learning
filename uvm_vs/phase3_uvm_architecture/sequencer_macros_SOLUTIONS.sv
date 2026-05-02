// SOLUTION: Sequencer Macros (m_sequencer vs p_sequencer)
import uvm_pkg::*;
`include "uvm_macros.svh"

class my_custom_sequencer extends uvm_sequencer;
  `uvm_component_utils(my_custom_sequencer)

  int max_delay = 100;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction
endclass

class my_sequence extends uvm_sequence;
  `uvm_object_utils(my_sequence)

  `uvm_declare_p_sequencer(my_custom_sequencer)

  function new(string name = "my_sequence");
    super.new(name);
  endfunction

  task body();
    `uvm_info("SEQ", $sformatf("Running on sequencer: %s", m_sequencer.get_full_name()), UVM_LOW)
    `uvm_info("SEQ", $sformatf("Sequencer max_delay is: %0d", p_sequencer.max_delay), UVM_LOW)
  endtask
endclass
