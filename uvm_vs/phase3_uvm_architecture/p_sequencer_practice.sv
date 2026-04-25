// Practice: m_sequencer vs p_sequencer
import uvm_pkg::*;
`include "uvm_macros.svh"

class my_sequencer extends uvm_sequencer;
  `uvm_component_utils(my_sequencer)

  // Custom property we want to access from the sequence
  int custom_timeout = 500;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction
endclass

class my_sequence extends uvm_sequence;
  `uvm_object_utils(my_sequence)

  // TODO 1: Declare the p_sequencer using the appropriate macro.
  // The type of the sequencer is 'my_sequencer'.


  function new(string name="my_sequence");
    super.new(name);
  endfunction

  task body();
    // TODO 2: Access the 'custom_timeout' variable from the sequencer.
    // Assign it to a local variable 'timeout_val' and print it.
    // HINT: Use the p_sequencer handle you just declared.
    int timeout_val;

  endtask
endclass
