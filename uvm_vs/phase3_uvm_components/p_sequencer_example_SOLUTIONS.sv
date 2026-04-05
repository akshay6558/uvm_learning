// Custom Sequencer Definition
class custom_sequencer extends uvm_sequencer#(axi_seq_item);
  `uvm_component_utils(custom_sequencer)

  // Custom properties inside the sequencer
  bit enable_error_injection = 0;
  int error_type = 1;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction
endclass

// Sequence trying to access the custom sequencer properties
class error_injection_seq extends uvm_sequence#(axi_seq_item);
  `uvm_object_utils(error_injection_seq)

  // SOLUTION 1: Declare the p_sequencer macro for custom_sequencer
  `uvm_declare_p_sequencer(custom_sequencer)

  function new(string name = "error_injection_seq");
    super.new(name);
  endfunction

  virtual task body();
    axi_seq_item req;

    req = axi_seq_item::type_id::create("req");
    start_item(req);

    assert(req.randomize());

    // SOLUTION 2: Access the custom property from the sequencer using p_sequencer
    if(p_sequencer.enable_error_injection) begin
      `uvm_info("SEQ", "Injecting error based on sequencer configuration!", UVM_LOW)
      // Corrupt the data or address based on error_type...
      if (p_sequencer.error_type == 1)
        req.addr = 32'hFFFF_FFFF;
    end

    finish_item(req);
  endtask
endclass
