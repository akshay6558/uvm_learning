// m_seq_p_seq_practice_SOLUTIONS.sv
// Solution File: m_sequencer vs p_sequencer

class my_custom_sequencer extends uvm_sequencer #(uvm_sequence_item);
  `uvm_component_utils(my_custom_sequencer)

  int sequence_limit = 50;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction
endclass

class my_sequence extends uvm_sequence #(uvm_sequence_item);
  `uvm_object_utils(my_sequence)

  // Solution 1
  `uvm_declare_p_sequencer(my_custom_sequencer)

  function new(string name="my_sequence");
    super.new(name);
  endfunction

  task body();
    int limit;

    // Solution 2
    // limit = m_sequencer.sequence_limit;
    // DOES NOT WORK: Because m_sequencer is of base type uvm_sequencer_base,
    // which has no property named 'sequence_limit'.

    // Solution 3
    limit = p_sequencer.sequence_limit;
    // THIS WORKS: Because p_sequencer is casted to my_custom_sequencer.

  endtask
endclass
