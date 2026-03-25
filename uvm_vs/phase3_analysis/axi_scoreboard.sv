`ifndef AXI_SCOREBOARD_SV
`define AXI_SCOREBOARD_SV

// Define specialized analysis import macros for multiple inputs
`uvm_analysis_imp_decl(_actual)
`uvm_analysis_imp_decl(_expected)

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 5: Declare two analysis imp ports: actual_imp and expected_imp
  // Hint: uvm_analysis_imp_actual #(axi_seq_item, axi_scoreboard) actual_imp;

  // Associative array to act as a sparse memory map predictor
  logic [31:0] mem_model [logic [31:0]];

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 6: Instantiate the imp ports
    // actual_imp = new("actual_imp", this);
  endfunction

  // TODO 7: Implement write_expected (from a reference model, if any)
  // For this exercise, we'll act as our own reference model using the associative array.
  virtual function void write_expected(axi_seq_item t);
    // This could receive transactions from a predictor
  endfunction

  // TODO 8: Implement write_actual (from the DUT monitor)
  // Hint: virtual function void write_actual(axi_seq_item t);
    // Process write transactions by updating mem_model
    // Process read transactions by comparing t.rdata against mem_model[t.addr]

endclass

`endif