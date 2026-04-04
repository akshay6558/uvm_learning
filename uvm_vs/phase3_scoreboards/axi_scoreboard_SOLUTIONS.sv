`ifndef AXI_SCOREBOARD_SOLUTIONS_SV
`define AXI_SCOREBOARD_SOLUTIONS_SV

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // SOLUTION 1: Declare two uvm_tlm_analysis_fifos.
  uvm_tlm_analysis_fifo #(axi_seq_item) expected_fifo;
  uvm_tlm_analysis_fifo #(axi_seq_item) actual_fifo;

  // For tracking statistics
  int match_count = 0;
  int mismatch_count = 0;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // SOLUTION 2: Instantiate both FIFOs.
    expected_fifo = new("expected_fifo", this);
    actual_fifo   = new("actual_fifo", this);
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item exp_tx;
    axi_seq_item act_tx;

    forever begin
      // SOLUTION 3: Get a transaction from the expected_fifo and actual_fifo.
      expected_fifo.get(exp_tx);
      actual_fifo.get(act_tx);

      // SOLUTION 4: Compare the transactions.
      if (exp_tx.compare(act_tx)) begin
        match_count++;
        `uvm_info(get_type_name(), "Transaction match successful", UVM_HIGH)
      end else begin
        mismatch_count++;
        `uvm_error(get_type_name(), $sformatf("Mismatch detected!\nEXPECTED:\n%s\nACTUAL:\n%s",
                                              exp_tx.sprint(), act_tx.sprint()))
      end
    end
  endtask

  // Print final summary
  function void report_phase(uvm_phase phase);
    super.report_phase(phase);
    `uvm_info(get_type_name(), $sformatf("Scoreboard Summary: Matches = %0d, Mismatches = %0d", match_count, mismatch_count), UVM_NONE)
  endfunction

endclass

`endif
