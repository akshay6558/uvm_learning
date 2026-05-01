`ifndef AXI_SCOREBOARD_SV
`define AXI_SCOREBOARD_SV

// TODO 1: Declare the analysis imp macros for handling multiple exports.
// We need one export for handling AXI Write transactions and one for AXI Read transactions.
`uvm_analysis_imp_decl(_axi_write)
`uvm_analysis_imp_decl(_axi_read)

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 1 (continued): Declare the analysis exports
  uvm_analysis_imp_axi_write #(axi_seq_item, axi_scoreboard) axi_write_export;
  uvm_analysis_imp_axi_read  #(axi_seq_item, axi_scoreboard) axi_read_export;

  // Memory model using an associative array
  // Key: 32-bit address, Value: 32-bit data
  bit [31:0] mem_model [bit [31:0]];

  int num_writes_received;
  int num_reads_received;
  int num_mismatches;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    num_writes_received = 0;
    num_reads_received = 0;
    num_mismatches = 0;
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 1 (continued): Instantiate the analysis exports
    axi_write_export = new("axi_write_export", this);
    axi_read_export  = new("axi_read_export", this);
  endfunction

  // TODO 2: Implement the write function for AXI Write transactions
  virtual function void write_axi_write(axi_seq_item txn);
    num_writes_received++;
    `uvm_info(get_type_name(), $sformatf("Received Write: Addr=0x%08h, Data=0x%08h", txn.addr, txn.wdata), UVM_HIGH)

    // Update memory model
    mem_model[txn.addr] = txn.wdata;
  endfunction

  // TODO 3: Implement the write function for AXI Read transactions
  virtual function void write_axi_read(axi_seq_item txn);
    bit [31:0] expected_data;

    num_reads_received++;
    `uvm_info(get_type_name(), $sformatf("Received Read: Addr=0x%08h, Data=0x%08h", txn.addr, txn.rdata), UVM_HIGH)

    // Get expected data (default to 0 if uninitialized)
    if (mem_model.exists(txn.addr)) begin
      expected_data = mem_model[txn.addr];
    end else begin
      expected_data = 32'h00000000;
    end

    // TODO 4: Compare expected_data with the actual data (txn.rdata).
    if (txn.rdata !== expected_data) begin
      num_mismatches++;
      `uvm_error(get_type_name(), $sformatf("DATA MISMATCH at Addr=0x%08h! Expected: 0x%08h, Actual: 0x%08h",
                                             txn.addr, expected_data, txn.rdata))
    end else begin
      `uvm_info(get_type_name(), $sformatf("Data Match at Addr=0x%08h: 0x%08h", txn.addr, expected_data), UVM_HIGH)
    end
  endfunction

  virtual function void report_phase(uvm_phase phase);
    super.report_phase(phase);
    `uvm_info(get_type_name(), $sformatf("Scoreboard Report:\n  Writes: %0d\n  Reads:  %0d\n  Errors: %0d",
                                          num_writes_received, num_reads_received, num_mismatches), UVM_LOW)
    if (num_mismatches == 0 && num_reads_received > 0) begin
      `uvm_info(get_type_name(), "TEST PASSED: All read data matches expected memory model!", UVM_LOW)
    end else if (num_mismatches > 0) begin
      `uvm_error(get_type_name(), "TEST FAILED: Data mismatches detected.")
    end
  endfunction

endclass

`endif
