`ifndef AXI_SCOREBOARD_SV
`define AXI_SCOREBOARD_SV

// Define custom macros for the analysis imp suffixes
`uvm_analysis_imp_decl(_master)
`uvm_analysis_imp_decl(_slave)

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 1: Declare two uvm_analysis_imp ports:
  // - master_export (uses _master suffix, handles axi_seq_item)
  // - slave_export (uses _slave suffix, handles axi_seq_item)
  // -------------------------------------------------------------------------

  // -------------------------------------------------------------------------

  // Data storage
  // TODO 2: Declare an associative array named 'expected_memory'
  // that stores logic [31:0] (data) keyed by an int (address)
  // -------------------------------------------------------------------------

  // -------------------------------------------------------------------------

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 3: Instantiate both analysis imp ports
    // -------------------------------------------------------------------------

    // -------------------------------------------------------------------------
  endfunction

  // TODO 4: Implement the write function for the master export
  // Predictor logic: If it's a write, store the data in expected_memory at the given address
  // -------------------------------------------------------------------------
  virtual function void write_master(axi_seq_item tr);

  endfunction
  // -------------------------------------------------------------------------

  // TODO 5: Implement the write function for the slave export
  // Comparator logic: If it's a read (write_enable == 0), compare the slave's rdata
  // with the value stored in expected_memory for that address.
  // -------------------------------------------------------------------------
  virtual function void write_slave(axi_seq_item tr);

  endfunction
  // -------------------------------------------------------------------------

endclass

`endif
