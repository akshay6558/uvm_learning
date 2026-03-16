`uvm_analysis_imp_decl(_master)
`uvm_analysis_imp_decl(_slave)

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 1: Declare the analysis exports for master and slave
  // HINT: Use uvm_analysis_imp_master and uvm_analysis_imp_slave parameterized with axi_seq_item and this class

  // TODO 2: Declare an associative array to store expected data by address
  // HINT: logic [31:0] expected_mem [logic [31:0]];

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 3: Construct the analysis exports using new()
  endfunction

  // Function called when the master monitor sends a transaction
  virtual function void write_master(axi_seq_item item);
    // TODO 4: If it's a write operation, store the wdata in expected_mem using the addr as the key
  endfunction

  // Function called when the slave monitor sends a transaction
  virtual function void write_slave(axi_seq_item item);
    // TODO 5: If it's a read operation, check if the addr exists in expected_mem
    // If it exists, compare expected_mem[addr] with item.rdata
    // Print a UVM_INFO if it matches, or a UVM_ERROR if there's a mismatch
  endfunction

endclass
