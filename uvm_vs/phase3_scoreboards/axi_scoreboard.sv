`ifndef AXI_SCOREBOARD_SV
`define AXI_SCOREBOARD_SV

// We need a macro to create custom implementations for two different analysis exports.
// `uvm_analysis_imp_decl defines a new analysis implementation class with a custom write method name.
`uvm_analysis_imp_decl(_master)
`uvm_analysis_imp_decl(_slave)

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 1: Declare two analysis exports (implementations).
  // - One for the master monitor, using the custom _master suffix. Name it 'master_export'.
  // - One for the slave monitor, using the custom _slave suffix. Name it 'slave_export'.
  // Use axi_seq_item and axi_scoreboard as the type parameters.


  // TODO 2: Declare an associative array to hold expected transactions.
  // The key should be an integer (the transaction ID).
  // The value should be an axi_seq_item. Name it 'expected_transactions'.


  function new(string name, uvm_component parent);
    super.new(name, parent);
    // TODO 3: Construct the two exports using the standard new() constructor.
    // Remember to pass the name string and 'this'.

  endfunction

  // This function is automatically called when the MASTER monitor broadcasts an item
  virtual function void write_master(axi_seq_item item);
    `uvm_info("SCB", $sformatf("Master initiated transaction ID: %0d", item.id), UVM_HIGH)

    // We make a clone of the item to store it safely, as the original might be modified by the monitor.
    $cast(expected_transactions[item.id], item.clone());
  endfunction

  // This function is automatically called when the SLAVE monitor broadcasts an item
  virtual function void write_slave(axi_seq_item item);
    `uvm_info("SCB", $sformatf("Slave completed transaction ID: %0d", item.id), UVM_HIGH)

    // TODO 4: Implement the checking logic.
    // 1. Check if the 'expected_transactions' array contains an entry for 'item.id' (use .exists()).
    // 2. If it does NOT exist, issue a `uvm_error stating an unexpected response was received for the ID.
    // 3. If it DOES exist:
    //    a. Compare 'item.wdata' with the stored expected data. If they mismatch, issue a `uvm_error.
    //    b. Delete the entry from 'expected_transactions' (use .delete()).


  endfunction

  // Check at the end of the test if there are any pending transactions that never completed
  virtual function void check_phase(uvm_phase phase);
    super.check_phase(phase);
    if (expected_transactions.size() > 0) begin
      `uvm_error("SCB", $sformatf("%0d transactions initiated but never completed by slave!", expected_transactions.size()))
    end
  endfunction

endclass

`endif
