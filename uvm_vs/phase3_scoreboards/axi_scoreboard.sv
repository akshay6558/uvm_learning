`ifndef AXI_SCOREBOARD_SV
`define AXI_SCOREBOARD_SV

// TODO 1: Declare the analysis imp macros for master and slave
// Hint: Look at 02_tlm_and_scoreboards.md for `uvm_analysis_imp_decl
// ...


class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 2: Declare the analysis exports
  // Declare 'master_export' using the _master macro you defined above
  // Declare 'slave_export' using the _slave macro you defined above
  // ...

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
    // e.g., master_export = new("master_export", this);
    // ...
  endfunction

  // -----------------------------------------------------------
  // TODO 4A: Implement the write_master function
  // -----------------------------------------------------------
  // This function receives transactions from the Master Monitor
  virtual function void write_master(axi_seq_item item);
    `uvm_info("SCB_MASTER", $sformatf("Received Master Request: Addr=%0h, WriteEn=%0b, WData=%0h", item.addr, item.write_enable, item.wdata), UVM_LOW)

    if (item.write_enable) begin
      // Predict Write Behavior:
      // 1. Update our internal expected_memory with item.wdata at item.addr
      // 2. Predict the slave will respond with OKAY (bresp = 0). Push 0 to expected_bresp_q.

      // ... your code here ...

    end else begin
      // Predict Read Behavior:
      // 1. Check if the address exists in our expected_memory (using .exists())
      // 2. If it exists, push that value to expected_rdata_q. Otherwise, push 0.
      // 3. Predict the slave will respond with OKAY (rresp = 0). Push 0 to expected_rresp_q.

      // ... your code here ...

    end
  endfunction

  // -----------------------------------------------------------
  // TODO 4B: Implement the write_slave function
  // -----------------------------------------------------------
  // This function receives transactions from the Slave Monitor
  virtual function void write_slave(axi_seq_item item);
    `uvm_info("SCB_SLAVE", $sformatf("Received Slave Response: BResp=%0h, RData=%0h, RResp=%0h", item.bresp, item.rdata, item.rresp), UVM_LOW)

    // A real AXI scoreboard would need a more robust way to match responses to requests
    // (e.g., using transaction IDs), but for our simple in-order setup, we can pop from the queues.

    if (/* How do we know it's a write response? Hint: usually bresp is only set on writes, or we can check what's in the queue */ expected_bresp_q.size() > 0) begin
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
