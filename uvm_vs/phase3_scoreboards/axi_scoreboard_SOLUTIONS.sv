// Define IMP macros for master and slave connections
`uvm_analysis_imp_decl(_master)
`uvm_analysis_imp_decl(_slave)

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // Two analysis IMPs for routing transactions from different monitors
  uvm_analysis_imp_master #(axi_seq_item, axi_scoreboard) master_imp;
  uvm_analysis_imp_slave  #(axi_seq_item, axi_scoreboard) slave_imp;

  // Queue to hold expected transactions (in-order checking)
  axi_seq_item expected_queue[$];

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // Instantiate both IMPs
    master_imp = new("master_imp", this);
    slave_imp  = new("slave_imp",  this);
  endfunction

  // write_master receives transactions going INTO the DUT
  virtual function void write_master(axi_seq_item txn);
    axi_seq_item expected_txn;

    // We clone the transaction because the monitor might reuse the object
    if (!$cast(expected_txn, txn.clone())) begin
      `uvm_fatal("SCB", "Failed to cast cloned transaction")
    end

    // Store it in the expected queue
    expected_queue.push_back(expected_txn);
    `uvm_info("SCB_MASTER", $sformatf("Stored expected transaction: ADDR=0x%0h, DATA=0x%0h", txn.addr, txn.wdata), UVM_HIGH)
  endfunction

  // write_slave receives transactions coming OUT OF the DUT
  virtual function void write_slave(axi_seq_item txn);
    axi_seq_item expected_txn;

    // Check for unexpected extra output
    if (expected_queue.size() == 0) begin
      `uvm_error("SCB_SLAVE", $sformatf("Received output transaction but expected queue is empty! ADDR=0x%0h", txn.addr))
      return;
    end

    // Pop the oldest expected transaction
    expected_txn = expected_queue.pop_front();

    // Compare expected vs actual
    if (expected_txn.compare(txn)) begin
      `uvm_info("SCB_MATCH", "Transaction matched successfully!", UVM_MEDIUM)
    end else begin
      `uvm_error("SCB_MISMATCH", $sformatf("Mismatch! Expected ADDR=0x%0h DATA=0x%0h, Got ADDR=0x%0h DATA=0x%0h",
                 expected_txn.addr, expected_txn.wdata, txn.addr, txn.wdata))
    end
  endfunction

endclass
