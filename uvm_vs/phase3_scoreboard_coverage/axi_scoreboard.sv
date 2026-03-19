class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 1: Declare analysis exports for expected and actual transactions
  // HINT: Use uvm_analysis_export #(axi_seq_item)


  // TODO 2: Declare TLM FIFOs to buffer incoming transactions
  // HINT: Use uvm_tlm_analysis_fifo #(axi_seq_item)


  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 3: Instantiate exports and FIFOs
    // HINT: Create them using `new("name", this)`

  endfunction

  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    // TODO 4: Connect the exports to the FIFO analysis exports
    // HINT: act_export.connect(act_fifo.analysis_export);

  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item act_txn, exp_txn;

    // The scoreboard comparison loop
    forever begin
      // Get the next expected and actual transactions (blocking call)
      // exp_fifo.get(exp_txn);
      // act_fifo.get(act_txn);

      // Perform the comparison
      /*
      if (!act_txn.compare(exp_txn)) begin
        `uvm_error("SCBD", $sformatf("Mismatch detected!\nExpected: %s\nActual: %s", exp_txn.convert2string(), act_txn.convert2string()))
      end else begin
        `uvm_info("SCBD", "Transaction Match Successful!", UVM_HIGH)
      end
      */
    end
  endtask
endclass
