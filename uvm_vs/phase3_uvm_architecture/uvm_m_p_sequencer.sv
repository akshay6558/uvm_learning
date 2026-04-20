// UVM m_sequencer vs p_sequencer Practice

import uvm_pkg::*;
`include "uvm_macros.svh"

// Define a basic transaction
class my_tx extends uvm_sequence_item;
  `uvm_object_utils(my_tx)
  function new(string name="my_tx"); super.new(name); endfunction
endclass

// ==========================================
// CUSTOM SEQUENCER
// ==========================================
class my_custom_sequencer extends uvm_sequencer#(my_tx);
  `uvm_component_utils(my_custom_sequencer)

  // A custom property specific to this sequencer
  int max_retries = 5;

  function new(string name="my_custom_sequencer", uvm_component parent=null);
    super.new(name, parent);
  endfunction
endclass

// ==========================================
// SEQUENCE
// ==========================================
class my_sequence extends uvm_sequence#(my_tx);
  `uvm_object_utils(my_sequence)

  // TODO 1: Declare the p_sequencer handle for 'my_custom_sequencer'.
  // Use the appropriate UVM macro.


  function new(string name="my_sequence");
    super.new(name);
  endfunction

  task body();
    // TODO 2: Attempt to access 'max_retries' using the base m_sequencer handle.
    // NOTE: In a real simulation, this will cause a compile error because
    // uvm_sequencer_base does not have a 'max_retries' property!
    // Write the code, then comment it out with a note explaining why it fails.


    // TODO 3: Access 'max_retries' using the p_sequencer handle.
    // Print its value using `uvm_info.

  endtask
endclass
