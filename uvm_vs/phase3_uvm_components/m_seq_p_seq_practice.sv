// m_seq_p_seq_practice.sv
// Practice File: m_sequencer vs p_sequencer

class my_custom_sequencer extends uvm_sequencer #(uvm_sequence_item);
  `uvm_component_utils(my_custom_sequencer)

  // A custom property that base m_sequencer doesn't know about
  int sequence_limit = 50;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction
endclass

class my_sequence extends uvm_sequence #(uvm_sequence_item);
  `uvm_object_utils(my_sequence)

  // TODO 1: Use the macro to declare p_sequencer of type my_custom_sequencer


  function new(string name="my_sequence");
    super.new(name);
  endfunction

  task body();
    int limit;

    // TODO 2: Attempt to read 'sequence_limit' from the m_sequencer handle.
    // Does it work? Write why in a comment.
    // limit = m_sequencer.sequence_limit;

    // TODO 3: Read 'sequence_limit' using the p_sequencer handle.
    // limit = ...

  endtask
endclass
