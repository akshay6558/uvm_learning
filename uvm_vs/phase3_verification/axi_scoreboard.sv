class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TLM Analysis Export to receive transactions from the monitor
  uvm_analysis_export #(axi_seq_item) ap_export;

  // TLM FIFO to store incoming transactions before processing them
  uvm_tlm_analysis_fifo #(axi_seq_item) ap_fifo;

  // Internal memory model (Associative array: mem[addr] = data)
  bit [31:0] expected_mem [bit [31:0]];

  // Statistics counters
  int total_writes = 0;
  int successful_reads = 0;
  int failed_reads = 0;

  function new(string name = "axi_scoreboard", uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 5: Create the export and the FIFO instances
    // Syntax: ap_export = new("ap_export", this);
    // Syntax: ap_fifo = new("ap_fifo", this);


  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    // TODO 6: Connect the export to the FIFO's analysis_export
    // Syntax: ap_export.connect(ap_fifo.analysis_export);


  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item item;

    forever begin
      // TODO 7: Get the next transaction from the FIFO
      // Syntax: ap_fifo.get(item);


      if (item.write_enable) begin
        // TODO 8: Update internal memory model and increment total_writes
        // expected_mem[item.addr] = item.wdata;
        // total_writes++;


        `uvm_info(get_type_name(), $sformatf("Stored WRITE: Addr=0x%0h, Data=0x%0h", item.addr, item.wdata), UVM_LOW)
      end else begin
        // Check Read data against expected memory
        if (expected_mem.exists(item.addr)) begin
          if (expected_mem[item.addr] == item.rdata) begin
            successful_reads++;
            `uvm_info(get_type_name(), $sformatf("MATCH! Addr=0x%0h: Expected=0x%0h, Actual=0x%0h", item.addr, expected_mem[item.addr], item.rdata), UVM_LOW)
          end else begin
            failed_reads++;
            `uvm_error(get_type_name(), $sformatf("MISMATCH! Addr=0x%0h: Expected=0x%0h, Actual=0x%0h", item.addr, expected_mem[item.addr], item.rdata))
          end
        end else begin
          `uvm_warning(get_type_name(), $sformatf("Read from uninitialized address: 0x%0h", item.addr))
        end
      end
    end
  endtask

  virtual function void report_phase(uvm_phase phase);
    super.report_phase(phase);
    `uvm_info(get_type_name(), "---------------------------------------", UVM_NONE)
    `uvm_info(get_type_name(), "SCOREBOARD SUMMARY STATISTICS", UVM_NONE)
    `uvm_info(get_type_name(), "---------------------------------------", UVM_NONE)
    `uvm_info(get_type_name(), $sformatf("Total Writes Processed: %0d", total_writes), UVM_NONE)
    `uvm_info(get_type_name(), $sformatf("Successful Reads:       %0d", successful_reads), UVM_NONE)
    `uvm_info(get_type_name(), $sformatf("Failed Reads:           %0d", failed_reads), UVM_NONE)
    `uvm_info(get_type_name(), "---------------------------------------", UVM_NONE)

    if (failed_reads > 0) begin
      `uvm_error(get_type_name(), "Test failed due to read mismatches!")
    end else if (successful_reads > 0) begin
      `uvm_info(get_type_name(), "All reads matched expected data!", UVM_NONE)
    end
  endfunction

endclass
