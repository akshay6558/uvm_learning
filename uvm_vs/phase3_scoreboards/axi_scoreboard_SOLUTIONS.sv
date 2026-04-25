// axi_scoreboard_SOLUTIONS.sv
// Goal: Implement a UVM scoreboard that compares Master (Expected) vs Slave (Actual) transactions

// We need a special macro when a component has MULTIPLE analysis imports of the same type.
// This macro creates new "imp" types that will call specific write functions (e.g., write_master, write_slave)
// instead of the default write() function.
// TODO 1: Uncomment and use the uvm_analysis_imp_decl macro to create two new imp types:
//         _master and _slave
`uvm_analysis_imp_decl(_master)
`uvm_analysis_imp_decl(_slave)

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 2: Declare the two analysis implementation ports using the types defined in TODO 1.
  // They should be named 'master_export' and 'slave_export', and take 'axi_seq_item' and 'axi_scoreboard'.
  uvm_analysis_imp_master#(axi_seq_item, axi_scoreboard) master_export;
  uvm_analysis_imp_slave#(axi_seq_item, axi_scoreboard) slave_export;

  // Internal queue to store expected transactions from the master
  axi_seq_item expected_q[$];

  int match_count;
  int mismatch_count;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    match_count = 0;
    mismatch_count = 0;
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 3: Instantiate the two analysis implementation ports
    master_export = new("master_export", this);
    slave_export = new("slave_export", this);
  endfunction

  // TODO 4: Implement the write function for the master export.
  // This function should be named 'write_master'.
  // It receives an 'axi_seq_item' (let's call it 'req').
  // Inside, it should push the cloned 'req' to the 'expected_q' for later comparison.
  function void write_master(axi_seq_item req);
    axi_seq_item expected_item;
    $cast(expected_item, req.clone()); // Always clone items stored in queues!
    expected_q.push_back(expected_item);
    `uvm_info("SCB", $sformatf("Stored expected transaction: Addr=0x%0h", expected_item.addr), UVM_HIGH)
  endfunction

  // TODO 5: Implement the write function for the slave export.
  // This function should be named 'write_slave'.
  // It receives an 'axi_seq_item' (let's call it 'rsp').
  // Inside, it should:
  // 1. Check if 'expected_q' is empty. If it is, flag a UVM_ERROR ("Unexpected response received!").
  // 2. If not empty, pop the front item from 'expected_q' (this is the expected_item).
  // 3. Compare 'expected_item' and 'rsp'. (For simplicity, just compare 'addr' and 'write_enable').
  //    If they match, increment 'match_count' and print UVM_INFO.
  //    If they don't match, increment 'mismatch_count' and print UVM_ERROR showing expected vs actual.
  function void write_slave(axi_seq_item rsp);
    axi_seq_item expected_item;

    if (expected_q.size() == 0) begin
      `uvm_error("SCB", "Unexpected response received! Queue is empty.")
      mismatch_count++;
      return;
    end

    expected_item = expected_q.pop_front();

    if (expected_item.addr == rsp.addr && expected_item.write_enable == rsp.write_enable) begin
      match_count++;
      `uvm_info("SCB", $sformatf("Match! Addr: 0x%0h, WE: %0b", rsp.addr, rsp.write_enable), UVM_HIGH)
    end else begin
      mismatch_count++;
      `uvm_error("SCB", $sformatf("Mismatch! Expected [Addr: 0x%0h, WE: %0b], Actual [Addr: 0x%0h, WE: %0b]",
                                  expected_item.addr, expected_item.write_enable,
                                  rsp.addr, rsp.write_enable))
    end
  endfunction

  function void report_phase(uvm_phase phase);
    super.report_phase(phase);
    `uvm_info("SCB_REPORT", "-----------------------------------------", UVM_NONE)
    `uvm_info("SCB_REPORT", $sformatf("Scoreboard Results: Matches = %0d, Mismatches = %0d", match_count, mismatch_count), UVM_NONE)
    if (expected_q.size() > 0) begin
      `uvm_error("SCB_REPORT", $sformatf("Scoreboard still has %0d uncompared expected transactions!", expected_q.size()))
    end
    `uvm_info("SCB_REPORT", "-----------------------------------------", UVM_NONE)
  endfunction

endclass
