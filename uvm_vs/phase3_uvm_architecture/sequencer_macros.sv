// Practice: Sequencer Macros (m_sequencer vs p_sequencer)
// Follow the TODOs to complete the implementation.
import uvm_pkg::*;
`include "uvm_macros.svh"

class my_custom_sequencer extends uvm_sequencer;
  `uvm_component_utils(my_custom_sequencer)

  // Custom configuration property in the sequencer
  int max_delay = 100;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction
endclass

class my_sequence extends uvm_sequence;
  `uvm_object_utils(my_sequence)

  // TODO 1: Declare the p_sequencer macro pointing to my_custom_sequencer
  // This macro creates a variable named 'p_sequencer' of type 'my_custom_sequencer'
  // and casts 'm_sequencer' to it automatically.
  // ...

  function new(string name = "my_sequence");
    super.new(name);
  endfunction

  task body();
    // The sequence is running.
    // We want to access the custom property 'max_delay' from the sequencer.

    // TODO 2: Print the sequencer's name using the generic 'm_sequencer' handle
    // ...

    // TODO 3: Print the custom property 'max_delay' using the typed 'p_sequencer' handle
    // ...
  endtask
endclass
