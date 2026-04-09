`ifndef AXI_SCOREBOARD_SV
`define AXI_SCOREBOARD_SV

`uvm_analysis_imp_decl(_master)
`uvm_analysis_imp_decl(_slave)

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // SOLUTION 1
  uvm_analysis_imp_master #(axi_seq_item, axi_scoreboard) master_export;
  uvm_analysis_imp_slave  #(axi_seq_item, axi_scoreboard) slave_export;

  // SOLUTION 2
  axi_seq_item expected_transactions[int];

  function new(string name, uvm_component parent);
    super.new(name, parent);
    // SOLUTION 3
    master_export = new("master_export", this);
    slave_export  = new("slave_export", this);
  endfunction

  virtual function void write_master(axi_seq_item item);
    `uvm_info("SCB", $sformatf("Master initiated transaction ID: %0d", item.id), UVM_HIGH)
    $cast(expected_transactions[item.id], item.clone());
  endfunction

  virtual function void write_slave(axi_seq_item item);
    `uvm_info("SCB", $sformatf("Slave completed transaction ID: %0d", item.id), UVM_HIGH)

    // SOLUTION 4
    if (!expected_transactions.exists(item.id)) begin
      `uvm_error("SCB", $sformatf("Unexpected response from slave for ID %0d", item.id))
    end else begin
      axi_seq_item expected = expected_transactions[item.id];
      if (item.wdata !== expected.wdata) begin
        `uvm_error("SCB_MISMATCH", $sformatf("Data mismatch for ID %0d. Expected: %0h, Actual: %0h", item.id, expected.wdata, item.wdata))
      end else begin
        `uvm_info("SCB_MATCH", $sformatf("Data matched for ID %0d", item.id), UVM_MEDIUM)
      end
      expected_transactions.delete(item.id);
    end
  endfunction

  virtual function void check_phase(uvm_phase phase);
    super.check_phase(phase);
    if (expected_transactions.size() > 0) begin
      `uvm_error("SCB", $sformatf("%0d transactions initiated but never completed by slave!", expected_transactions.size()))
    end
  endfunction

endclass

`endif
