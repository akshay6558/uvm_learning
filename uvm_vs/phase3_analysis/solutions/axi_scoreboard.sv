class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // FIFOs to receive expected data (from Master) and actual data (from Slave)
  uvm_tlm_analysis_fifo #(axi_seq_item) expected_fifo;
  uvm_tlm_analysis_fifo #(axi_seq_item) actual_fifo;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    // TODO 1: Create the expected_fifo and actual_fifo objects
    expected_fifo = new("expected_fifo", this);
    actual_fifo = new("actual_fifo", this);
  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item exp_tr, act_tr;

    forever begin
      // TODO 2: Wait for data in both FIFOs using the .get() method
      expected_fifo.get(exp_tr);
      actual_fifo.get(act_tr);

      // TODO 3: Compare expected transaction with actual transaction
      if (exp_tr.compare(act_tr)) begin
        `uvm_info("SCOREBOARD", "Match found!", UVM_LOW)
      end else begin
        `uvm_error("SCOREBOARD", "Mismatch found between expected and actual!")
      end

    end
  endtask
endclass
