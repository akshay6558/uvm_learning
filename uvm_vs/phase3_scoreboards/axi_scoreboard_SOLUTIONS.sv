// Macro to create custom analysis implementation ports for the scoreboard
`uvm_analysis_imp_decl(_expected)
`uvm_analysis_imp_decl(_actual)

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 4: Declare TWO analysis imp ports.
  // 1. exp_imp: using the _expected macro, expecting axi_seq_item, pointing to this class.
  // 2. act_imp: using the _actual macro, expecting axi_seq_item, pointing to this class.
  uvm_analysis_imp_expected #(axi_seq_item, axi_scoreboard) exp_imp;
  uvm_analysis_imp_actual   #(axi_seq_item, axi_scoreboard) act_imp;

  // A queue to store expected transactions
  axi_seq_item expected_q[$];

  function new(string name, uvm_component parent);
    super.new(name, parent);
    // TODO 5: Instantiate the two imp ports you declared above.
    exp_imp = new("exp_imp", this);
    act_imp = new("act_imp", this);
  endfunction

  // TODO 6: Implement the 'write_expected' function.
  // It should take an axi_seq_item 't' as an argument.
  // Inside, it should push 't' to the back of 'expected_q'.
  // (Optional: Add a uvm_info message)
  virtual function void write_expected(axi_seq_item t);
    `uvm_info("SCBD", $sformatf("Received Expected Txn to Addr=%0h", t.addr), UVM_HIGH)
    expected_q.push_back(t);
  endfunction

  // Implement the 'write_actual' function
  virtual function void write_actual(axi_seq_item t);
    axi_seq_item exp;

    if (expected_q.size() == 0) begin
      `uvm_error("SCBD", "Received actual transaction but expected queue is empty!")
      return;
    end

    exp = expected_q.pop_front();

    // Compare Expected vs Actual
    if (exp.addr !== t.addr) begin
      `uvm_error("SCBD", $sformatf("ADDR MISMATCH! Exp: %0h, Act: %0h", exp.addr, t.addr))
    end else if (exp.write_enable !== t.write_enable) begin
      `uvm_error("SCBD", "WE MISMATCH!")
    end else begin
      `uvm_info("SCBD", "Transaction MATCH!", UVM_MEDIUM)
    end
  endfunction

endclass
