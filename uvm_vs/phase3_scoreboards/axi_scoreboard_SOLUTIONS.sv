class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // Declare FIFOs to receive transactions
  uvm_tlm_analysis_fifo #(axi_seq_item) exp_fifo;
  uvm_tlm_analysis_fifo #(axi_seq_item) act_fifo;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    // Create the FIFOs
    exp_fifo = new("exp_fifo", this);
    act_fifo = new("act_fifo", this);
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item exp_tx;
    axi_seq_item act_tx;

    forever begin
      // Get the next expected transaction from the exp_fifo
      exp_fifo.get(exp_tx);

      // Get the next actual transaction from the act_fifo
      act_fifo.get(act_tx);

      // Compare the two transactions
      if (exp_tx.compare(act_tx)) begin
        `uvm_info("SCOREBOARD", $sformatf("Match! Addr: %0h", exp_tx.addr), UVM_LOW)
      end else begin
        `uvm_error("SCOREBOARD", $sformatf("MISMATCH! Expected: %s \n Actual: %s", exp_tx.sprint(), act_tx.sprint()))
      end
    end
  endtask
endclass
