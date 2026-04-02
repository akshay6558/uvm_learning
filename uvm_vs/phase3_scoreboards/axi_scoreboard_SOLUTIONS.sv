`ifndef AXI_SCOREBOARD_SOLUTIONS_SV
`define AXI_SCOREBOARD_SOLUTIONS_SV

// TODO 1: Declare the analysis imp macros for master and slave
`uvm_analysis_imp_decl(_master)
`uvm_analysis_imp_decl(_slave)

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 2: Declare the analysis exports
  uvm_analysis_imp_master #(axi_seq_item, axi_scoreboard) master_export;
  uvm_analysis_imp_slave  #(axi_seq_item, axi_scoreboard) slave_export;

  // Internal Memory Model to predict responses
  int expected_memory [int];

  // Queues to hold predicted responses until the slave sends the actual ones
  int expected_bresp_q [$];
  int expected_rdata_q [$];
  int expected_rresp_q [$];

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 3: Instantiate the analysis exports
    master_export = new("master_export", this);
    slave_export  = new("slave_export", this);
  endfunction

  // -----------------------------------------------------------
  // TODO 4A: Implement the write_master function
  // -----------------------------------------------------------
  virtual function void write_master(axi_seq_item item);
    `uvm_info("SCB_MASTER", $sformatf("Received Master Request: Addr=%0h, WriteEn=%0b, WData=%0h", item.addr, item.write_enable, item.wdata), UVM_LOW)

    if (item.write_enable) begin
      // Predict Write Behavior:
      expected_memory[item.addr] = item.wdata;
      expected_bresp_q.push_back(0); // 0 = OKAY
    end else begin
      // Predict Read Behavior:
      if (expected_memory.exists(item.addr)) begin
        expected_rdata_q.push_back(expected_memory[item.addr]);
      end else begin
        expected_rdata_q.push_back(0); // Default to 0 if uninitialized
      end
      expected_rresp_q.push_back(0); // 0 = OKAY
    end
  endfunction

  // -----------------------------------------------------------
  // TODO 4B: Implement the write_slave function
  // -----------------------------------------------------------
  virtual function void write_slave(axi_seq_item item);
    `uvm_info("SCB_SLAVE", $sformatf("Received Slave Response: BResp=%0h, RData=%0h, RResp=%0h", item.bresp, item.rdata, item.rresp), UVM_LOW)

    if (expected_bresp_q.size() > 0) begin
      int exp_bresp = expected_bresp_q.pop_front();
      if (item.bresp !== exp_bresp) begin
        `uvm_error("SCB_FAIL", $sformatf("Write Response Mismatch! Expected BResp: %0h, Actual: %0h", exp_bresp, item.bresp))
      end else begin
        `uvm_info("SCB_PASS", "Write Response MATCH!", UVM_LOW)
      end
    end
    else if (expected_rdata_q.size() > 0) begin
      int exp_rdata = expected_rdata_q.pop_front();
      int exp_rresp = expected_rresp_q.pop_front();

      if (item.rdata !== exp_rdata) begin
        `uvm_error("SCB_FAIL", $sformatf("Read Data Mismatch! Expected Data: %0h, Actual: %0h", exp_rdata, item.rdata))
      end else begin
        `uvm_info("SCB_PASS", "Read Data MATCH!", UVM_LOW)
      end

      if (item.rresp !== exp_rresp) begin
        `uvm_error("SCB_FAIL", $sformatf("Read Response Mismatch! Expected RResp: %0h, Actual: %0h", exp_rresp, item.rresp))
      end
    end
  endfunction

  virtual function void report_phase(uvm_phase phase);
    super.report_phase(phase);
    if (expected_bresp_q.size() != 0 || expected_rdata_q.size() != 0) begin
       `uvm_error("SCB_ORPHAN", "Scoreboard queues are not empty at end of test. Some responses were not received!")
    end else begin
       `uvm_info("SCB_SUCCESS", "All expected responses were received and verified.", UVM_NONE)
    end
  endfunction

endclass

`endif
