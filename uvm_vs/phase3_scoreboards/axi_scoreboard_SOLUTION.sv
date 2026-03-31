`ifndef AXI_SCOREBOARD_SOLUTION_SV
`define AXI_SCOREBOARD_SOLUTION_SV

// Define custom macros for the analysis imp suffixes
`uvm_analysis_imp_decl(_master)
`uvm_analysis_imp_decl(_slave)

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 1: Declare two uvm_analysis_imp ports:
  // - master_export (uses _master suffix, handles axi_seq_item)
  // - slave_export (uses _slave suffix, handles axi_seq_item)
  // -------------------------------------------------------------------------
  uvm_analysis_imp_master #(axi_seq_item, axi_scoreboard) master_export;
  uvm_analysis_imp_slave  #(axi_seq_item, axi_scoreboard) slave_export;
  // -------------------------------------------------------------------------

  // Data storage
  // TODO 2: Declare an associative array named 'expected_memory'
  // that stores logic [31:0] (data) keyed by an int (address)
  // -------------------------------------------------------------------------
  logic [31:0] expected_memory[int];
  // -------------------------------------------------------------------------

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 3: Instantiate both analysis imp ports
    // -------------------------------------------------------------------------
    master_export = new("master_export", this);
    slave_export  = new("slave_export", this);
    // -------------------------------------------------------------------------
  endfunction

  // TODO 4: Implement the write function for the master export
  // Predictor logic: If it's a write, store the data in expected_memory at the given address
  // -------------------------------------------------------------------------
  virtual function void write_master(axi_seq_item tr);
    if (tr.write_enable) begin
      expected_memory[tr.addr] = tr.wdata;
      `uvm_info("SCB_PREDICT", $sformatf("Stored expected data: %0h at address: %0h", tr.wdata, tr.addr), UVM_HIGH)
    end
  endfunction
  // -------------------------------------------------------------------------

  // TODO 5: Implement the write function for the slave export
  // Comparator logic: If it's a read (write_enable == 0), compare the slave's rdata
  // with the value stored in expected_memory for that address.
  // -------------------------------------------------------------------------
  virtual function void write_slave(axi_seq_item tr);
    if (!tr.write_enable) begin
      if (expected_memory.exists(tr.addr)) begin
        if (expected_memory[tr.addr] == tr.rdata) begin
          `uvm_info("SCB_PASS", $sformatf("Read data match for address %0h: %0h", tr.addr, tr.rdata), UVM_MEDIUM)
        end else begin
          `uvm_error("SCB_FAIL", $sformatf("Read data mismatch for address %0h. Expected: %0h, Actual: %0h",
                                           tr.addr, expected_memory[tr.addr], tr.rdata))
        end
      end else begin
        `uvm_warning("SCB_WARN", $sformatf("Read from uninitialized address: %0h", tr.addr))
      end
    end
  endfunction
  // -------------------------------------------------------------------------

endclass

`endif
