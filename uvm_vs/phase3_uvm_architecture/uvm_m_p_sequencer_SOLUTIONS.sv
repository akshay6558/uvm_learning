// UVM m_sequencer vs p_sequencer Solutions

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

  // TODO 1: Declare the p_sequencer handle
  `uvm_declare_p_sequencer(my_custom_sequencer)

  function new(string name="my_sequence");
    super.new(name);
  endfunction

  task body();
    // TODO 2: Attempt access via m_sequencer
    /*
       int val = m_sequencer.max_retries;

       Why this fails: m_sequencer is of type 'uvm_sequencer_base'.
       The compiler looks at uvm_sequencer_base, sees no 'max_retries'
       property, and throws an "Unresolved reference" error, even if
       at runtime it points to our custom sequencer.
    */

    // TODO 3: Access via p_sequencer
    `uvm_info("SEQ_RUN", $sformatf("Retrieved max_retries: %0d from custom sequencer", p_sequencer.max_retries), UVM_LOW)

  endtask
endclass
