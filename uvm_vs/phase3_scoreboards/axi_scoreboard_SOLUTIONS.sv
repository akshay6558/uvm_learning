class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // Analysis implementation port to receive transactions from monitor
  uvm_analysis_imp#(axi_seq_item, axi_scoreboard) item_collected_export;

  // Expected Memory Model (associative array mapping address to data)
  bit [31:0] expected_mem [*];

  // Statistics counters
  int num_writes = 0;
  int num_reads = 0;
  int num_matches = 0;
  int num_mismatches = 0;

  // Constructor
  function new(string name = "axi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  // Build Phase
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // Create the analysis export
    item_collected_export = new("item_collected_export", this);
  endfunction

  // The write method - called whenever monitor calls port.write(trans)
  virtual function void write(axi_seq_item trans);

    // Handle Write Transactions
    if (trans.write_enable) begin
      expected_mem[trans.addr] = trans.wdata;
      num_writes++;
      `uvm_info("SCB_WRITE", $sformatf("Stored Data: 0x%0h at Addr: 0x%0h", trans.wdata, trans.addr), UVM_HIGH)
    end

    // Handle Read Transactions
    else begin
      num_reads++;
      if (expected_mem.exists(trans.addr)) begin
        if (expected_mem[trans.addr] == trans.rdata) begin
          num_matches++;
          `uvm_info("SCB_MATCH", $sformatf("MATCH at Addr: 0x%0h | Expected: 0x%0h, Actual: 0x%0h", trans.addr, expected_mem[trans.addr], trans.rdata), UVM_HIGH)
        end else begin
          num_mismatches++;
          `uvm_error("SCB_MISMATCH", $sformatf("MISMATCH at Addr: 0x%0h | Expected: 0x%0h, Actual: 0x%0h", trans.addr, expected_mem[trans.addr], trans.rdata))
        end
      end else begin
        `uvm_warning("SCB_UNINIT_READ", $sformatf("Read from uninitialized address: 0x%0h", trans.addr))
      end
    end
  endfunction

  // Report Phase - summarize results
  virtual function void report_phase(uvm_phase phase);
    super.report_phase(phase);

    `uvm_info("SCB_REPORT", "--------------------------------------------------", UVM_NONE)
    `uvm_info("SCB_REPORT", "SCOREBOARD SUMMARY", UVM_NONE)
    `uvm_info("SCB_REPORT", "--------------------------------------------------", UVM_NONE)
    `uvm_info("SCB_REPORT", $sformatf("Total Writes:      %0d", num_writes), UVM_NONE)
    `uvm_info("SCB_REPORT", $sformatf("Total Reads:       %0d", num_reads), UVM_NONE)
    `uvm_info("SCB_REPORT", $sformatf("Total Matches:     %0d", num_matches), UVM_NONE)
    `uvm_info("SCB_REPORT", $sformatf("Total Mismatches:  %0d", num_mismatches), UVM_NONE)
    `uvm_info("SCB_REPORT", "--------------------------------------------------", UVM_NONE)

    if (num_mismatches > 0) begin
      `uvm_error("SCB_FAIL", "Test FAILED due to data mismatches!")
    end else if (num_reads > 0 && num_matches == num_reads) begin
      `uvm_info("SCB_PASS", "Test PASSED! All reads matched expected data.", UVM_NONE)
    end
  endfunction

endclass
