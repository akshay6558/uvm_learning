`uvm_analysis_imp_decl(_mon)

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 1: Declare the analysis implementation port
  // It receives axi_seq_item and connects to this scoreboard class
  // Name it 'mon_export' and use the _mon suffix
  uvm_analysis_imp_mon #(axi_seq_item, axi_scoreboard) mon_export;

  // TODO 2: Declare an associative array to act as our reference memory
  // It should map a 32-bit address to a 32-bit data value
  // Name it 'expected_mem'
  bit [31:0] expected_mem [int];

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 3: Instantiate the analysis export
    mon_export = new("mon_export", this);
  endfunction

  // TODO 4: Implement the write_mon function
  // This function is called by the analysis port whenever a transaction is received
  virtual function void write_mon(axi_seq_item item);

    // Check if it's a write transaction
    if (item.write_enable) begin
      // TODO 5: Update the reference memory
      // Store the written data at the given address in expected_mem
      // Optional: Add a uvm_info message
      expected_mem[item.addr] = item.wdata;
      `uvm_info("SCBD_WRITE", $sformatf("Stored Data: 0x%0h at Addr: 0x%0h", item.wdata, item.addr), UVM_HIGH)
    end
    else begin
      // It's a read transaction

      // TODO 6: Check if the address has been written to before
      // Use the .exists() method on the associative array
      if (expected_mem.exists(item.addr)) begin

        // TODO 7: Compare actual read data vs expected data
        // If it matches, print a UVM_INFO message (UVM_HIGH)
        // If it mismatches, print a UVM_ERROR message showing addr, expected, and actual
        if (item.rdata === expected_mem[item.addr]) begin
           `uvm_info("SCBD_PASS", $sformatf("Read Match! Addr: 0x%0h, Data: 0x%0h", item.addr, item.rdata), UVM_HIGH)
        end else begin
           `uvm_error("SCBD_FAIL", $sformatf("Mismatch at Addr: 0x%0h! Expected: 0x%0h, Actual: 0x%0h", item.addr, expected_mem[item.addr], item.rdata))
        end

      end
      else begin
        // TODO 8: Handle uninitialized reads
        // If reading from an uninitialized address, print a UVM_WARNING
        `uvm_warning("SCBD_UNINIT", $sformatf("Read from uninitialized address: 0x%0h. Actual Data: 0x%0h", item.addr, item.rdata))
      end
    end
  endfunction

endclass
