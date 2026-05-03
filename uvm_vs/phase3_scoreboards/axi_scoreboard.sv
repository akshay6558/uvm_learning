class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 1: Declare a uvm_analysis_imp port to receive items from the master monitor
  // uvm_analysis_imp#(axi_seq_item, axi_scoreboard) master_export;

  // Associative array to act as reference memory
  logic [31:0] ref_mem [int];

  function new(string name = "axi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 2: Create the analysis imp port
    // master_export = new("master_export", this);
  endfunction

  // TODO 3: Implement the write() function required by uvm_analysis_imp
  // virtual function void write(axi_seq_item item);
  //   `uvm_info("SCB", $sformatf("Received item: Addr=%0h, Write=%b", item.addr, item.write_enable), UVM_LOW)
  //
  //   // Basic scoreboard logic
  //   if (item.write_enable) begin
  //     // It's a write: Store the data in reference memory
  //     ref_mem[item.addr] = item.wdata;
  //     `uvm_info("SCB", $sformatf("Stored data %0h at address %0h", item.wdata, item.addr), UVM_LOW)
  //   end else begin
  //     // It's a read: Check against reference memory
  //     if (ref_mem.exists(item.addr)) begin
  //       if (item.rdata == ref_mem[item.addr]) begin
  //         `uvm_info("SCB_PASS", $sformatf("Read data %0h matches reference memory at address %0h", item.rdata, item.addr), UVM_LOW)
  //       end else begin
  //         `uvm_error("SCB_FAIL", $sformatf("Data mismatch at address %0h. Expected: %0h, Actual: %0h", item.addr, ref_mem[item.addr], item.rdata))
  //       end
  //     end else begin
  //       `uvm_warning("SCB_WARN", $sformatf("Read from uninitialized address %0h", item.addr))
  //     end
  //   end
  // endfunction

endclass
