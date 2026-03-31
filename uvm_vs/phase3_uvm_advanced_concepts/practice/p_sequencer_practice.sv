// Phase 3: UVM Advanced Components
// Topic: p_sequencer Practice

class custom_sequencer extends uvm_sequencer #(uvm_sequence_item);
  `uvm_component_utils(custom_sequencer)

  int sequencer_id;
  bit enable_special_mode;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    sequencer_id = 42;
    enable_special_mode = 1;
  endfunction
endclass

class custom_sequence extends uvm_sequence #(uvm_sequence_item);
  `uvm_object_utils(custom_sequence)

  // TODO 1: Use the `uvm_declare_p_sequencer()` macro to associate this sequence
  //         with the `custom_sequencer` class.

  task body();
    // TODO 2: Print out the `sequencer_id` from the custom sequencer using the `p_sequencer` handle.
    //         Example: `uvm_info("SEQ", $sformatf("ID: %0d", p_sequencer.sequencer_id), UVM_LOW)

    // TODO 3: Check if `enable_special_mode` is true using `p_sequencer`.
    //         If true, print a message "Special mode is enabled!".
  endtask
endclass
