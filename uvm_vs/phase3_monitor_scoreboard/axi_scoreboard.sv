`ifndef AXI_SCOREBOARD_SV
`define AXI_SCOREBOARD_SV

//-------------------------------------------------------------------------
// Class: axi_scoreboard
// Description: Compares expected transactions with actual observed
//              transactions to verify functional correctness.
//-------------------------------------------------------------------------

class axi_scoreboard extends uvm_scoreboard;

  // Register with UVM factory
  `uvm_component_utils(axi_scoreboard)

  // TODO 5: Declare two analysis exports (expected_exp and actual_exp)
  // parameterised with axi_seq_item to receive transactions
  // ----------------------------------------------------------------------
  // YOUR CODE HERE
  //
  // ----------------------------------------------------------------------

  // TODO 6: Declare two TLM analysis FIFOs (expected_fifo and actual_fifo)
  // parameterised with axi_seq_item to store the incoming transactions
  // ----------------------------------------------------------------------
  // YOUR CODE HERE
  //
  // ----------------------------------------------------------------------

  // Constructor
  function new(string name, uvm_component parent);
    super.new(name, parent);
    // TODO 7: Initialize the exports and FIFOs
    // ----------------------------------------------------------------------
    // YOUR CODE HERE
    //
    //
    //
    // ----------------------------------------------------------------------
  endfunction

  // Connect Phase
  virtual function void connect_phase(uvm_phase phase);
    // Connect exports to the FIFOs' analysis exports
    expected_exp.connect(expected_fifo.analysis_export);
    actual_exp.connect(actual_fifo.analysis_export);
  endfunction

  // Run Phase
  virtual task run_phase(uvm_phase phase);
    axi_seq_item exp_txn, act_txn;

    `uvm_info(get_type_name(), "Scoreboard running...", UVM_LOW)

    forever begin
      // Wait for items from both FIFOs
      expected_fifo.get(exp_txn);
      actual_fifo.get(act_txn);

      // TODO 8: Compare exp_txn and act_txn.
      // Use the built-in compare() method or compare individual fields.
      // If they match, print an info message (UVM_LOW).
      // If they mismatch, print an error message (UVM_ERROR) displaying both transactions using sprint().
      // ----------------------------------------------------------------------
      // YOUR CODE HERE
      //
      //
      //
      //
      //
      // ----------------------------------------------------------------------
    end
  endtask

  // Check Phase - Verify no pending transactions at the end of simulation
  virtual function void check_phase(uvm_phase phase);
    if (expected_fifo.used() > 0) begin
      `uvm_error(get_type_name(), $sformatf("Scoreboard check failed: %0d expected transactions left in FIFO at end of test.", expected_fifo.used()))
    end
    if (actual_fifo.used() > 0) begin
      `uvm_warning(get_type_name(), $sformatf("Scoreboard check warning: %0d actual transactions left in FIFO at end of test.", actual_fifo.used()))
    end
  endfunction

endclass

`endif