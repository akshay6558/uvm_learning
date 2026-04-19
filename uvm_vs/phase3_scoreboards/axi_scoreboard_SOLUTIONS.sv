class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // SOLUTION 1: Declare the reference memory model (associative array: address -> data)
  bit [31:0] ref_mem [int];

  // Declare analysis implementation ports for master and slave
  `uvm_analysis_imp_decl(_master)
  `uvm_analysis_imp_decl(_slave)

  uvm_analysis_imp_master #(axi_seq_item, axi_scoreboard) master_export;
  uvm_analysis_imp_slave  #(axi_slave_seq_item, axi_scoreboard)  slave_export;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    master_export = new("master_export", this);
    slave_export  = new("slave_export", this);
  endfunction

  virtual function void write_master(axi_seq_item item);
    // SOLUTION 2: Implement logic for master transactions (writes)
    if (item.write_enable) begin
       ref_mem[item.addr] = item.wdata;
       `uvm_info("SCB", $sformatf("Stored Data: addr=%0h, wdata=%0h", item.addr, item.wdata), UVM_LOW)
    end
  endfunction

  virtual function void write_slave(axi_slave_seq_item item);
    // SOLUTION 3: Implement logic for slave transactions (reads)
    // Note: In AXI, the slave returns the read data.
    if (ref_mem.exists(item.addr)) begin
        if (item.rdata == ref_mem[item.addr]) begin
            `uvm_info("SCB", $sformatf("MATCH! addr=%0h, rdata=%0h", item.addr, item.rdata), UVM_LOW)
        end else begin
            `uvm_error("SCB", $sformatf("MISMATCH! addr=%0h, Expected=%0h, Actual=%0h", item.addr, ref_mem[item.addr], item.rdata))
        end
    end else begin
        `uvm_error("SCB", $sformatf("Read from uninitialized address: %0h", item.addr))
    end
  endfunction

  virtual function void report_phase(uvm_phase phase);
      // SOLUTION 4: Print the final state of the reference memory
      `uvm_info("SCB_REPORT", "Final Memory State:", UVM_LOW)
      foreach(ref_mem[i]) begin
          `uvm_info("SCB_REPORT", $sformatf("Addr: %0h -> Data: %0h", i, ref_mem[i]), UVM_LOW)
      end
  endfunction

endclass
