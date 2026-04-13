// ==============================================================================
// UVM Sequencer Macros Practice - SOLUTIONS
// ==============================================================================
import uvm_pkg::*;
`include "uvm_macros.svh"

// Custom sequencer with an extra configuration field
class my_custom_sequencer extends uvm_sequencer#(uvm_sequence_item);
  `uvm_component_utils(my_custom_sequencer)

  int max_delay = 10;

  function new(string name = "my_custom_sequencer", uvm_component parent = null);
    super.new(name, parent);
  endfunction
endclass

// Sequence that needs to access the custom sequencer's properties
class my_sequence extends uvm_sequence#(uvm_sequence_item);
  `uvm_object_utils(my_sequence)

  // TODO 1: Use the macro to declare a typed sequencer pointer 'p_sequencer'
  // The type should be 'my_custom_sequencer'
  `uvm_declare_p_sequencer(my_custom_sequencer)

  function new(string name = "my_sequence");
    super.new(name);
  endfunction

  task body();
    int local_delay;

    // TODO 2: Access the 'max_delay' property from the custom sequencer using 'p_sequencer'
    // Assign it to 'local_delay'
    local_delay = p_sequencer.max_delay;

    $display("Sequence running with max delay: %0d", local_delay);
  endtask
endclass
