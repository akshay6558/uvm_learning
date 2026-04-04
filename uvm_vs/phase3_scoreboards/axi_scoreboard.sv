`ifndef AXI_SCOREBOARD_SV
`define AXI_SCOREBOARD_SV

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 1: Declare two uvm_tlm_analysis_fifos.
  // One for expected transactions (from predictor) named 'expected_fifo'.
  // One for actual transactions (from output monitor) named 'actual_fifo'.
  // They should be parameterized for 'axi_seq_item'.


  // For tracking statistics
  int match_count = 0;
  int mismatch_count = 0;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 2: Instantiate both FIFOs.

  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item exp_tx;
    axi_seq_item act_tx;

    forever begin
      // TODO 3: Get a transaction from the expected_fifo and actual_fifo.
      // Remember that get() is blocking, which is what we want here.



      // TODO 4: Compare the transactions.
      // Use the built-in compare() method: exp_tx.compare(act_tx).
      // If they match: increment match_count and print a UVM_INFO message.
      // If they mismatch: increment mismatch_count and print a UVM_ERROR message showing both transactions.
      // Hint: Use sprint() to format the transaction for the error message.


    end
  endtask

  // Print final summary
  function void report_phase(uvm_phase phase);
    super.report_phase(phase);
    `uvm_info(get_type_name(), $sformatf("Scoreboard Summary: Matches = %0d, Mismatches = %0d", match_count, mismatch_count), UVM_NONE)
  endfunction

endclass

`endif
