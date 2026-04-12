// TODO 1: Declare the analysis imp decl macros for _expected and _actual
`uvm_analysis_imp_decl(_expected)
`uvm_analysis_imp_decl(_actual)

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 2: Declare the expected and actual analysis exports
  uvm_analysis_imp_expected #(axi_seq_item, axi_scoreboard) exp_export;
  uvm_analysis_imp_actual   #(axi_seq_item, axi_scoreboard) act_export;

  // TODO 3: Declare an associative array to handle out-of-order transactions
  axi_seq_item expected_aa[int];

  function new(string name, uvm_component parent);
    super.new(name, parent);
    // TODO 4: Instantiate the analysis exports
    exp_export = new("exp_export", this);
    act_export = new("act_export", this);
  endfunction

  // TODO 5: Implement the write_expected function
  virtual function void write_expected(axi_seq_item tr);
    // Store the transaction in the associative array using its ID
    expected_aa[tr.id] = tr;
  endfunction

  // TODO 6: Implement the write_actual function
  virtual function void write_actual(axi_seq_item tr);
    axi_seq_item exp_tr;

    // Check if the ID exists in our expected associative array
    if (!expected_aa.exists(tr.id)) begin
      `uvm_error("SCB_UNEXPECTED", $sformatf("Received unexpected response for ID: %0d", tr.id))
      return;
    end

    // Retrieve the expected transaction
    exp_tr = expected_aa[tr.id];

    // Compare the data (assuming wdata for this example)
    if (tr.wdata != exp_tr.wdata) begin
      `uvm_error("SCB_MISMATCH", $sformatf("Data mismatch for ID %0d. Expected: %0h, Actual: %0h", tr.id, exp_tr.wdata, tr.wdata))
    end else begin
      `uvm_info("SCB_MATCH", $sformatf("Data match for ID %0d: %0h", tr.id, tr.wdata), UVM_HIGH)
    end

    // Remove the item from the associative array
    expected_aa.delete(tr.id);
  endfunction
endclass
