class axi_scoreboard_solution extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard_solution)

  // ✅ SOLUTION 1: Declare analysis exports for expected and actual transactions
  uvm_analysis_export #(axi_seq_item) act_export;
  uvm_analysis_export #(axi_seq_item) exp_export;

  // ✅ SOLUTION 2: Declare TLM FIFOs to buffer incoming transactions
  uvm_tlm_analysis_fifo #(axi_seq_item) act_fifo;
  uvm_tlm_analysis_fifo #(axi_seq_item) exp_fifo;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // ✅ SOLUTION 3: Instantiate exports and FIFOs
    act_export = new("act_export", this);
    exp_export = new("exp_export", this);
    act_fifo = new("act_fifo", this);
    exp_fifo = new("exp_fifo", this);
  endfunction

  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    // ✅ SOLUTION 4: Connect the exports to the FIFO analysis exports
    act_export.connect(act_fifo.analysis_export);
    exp_export.connect(exp_fifo.analysis_export);
  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item act_txn, exp_txn;

    // The scoreboard comparison loop
    forever begin
      // Get the next expected and actual transactions (blocking call)
      exp_fifo.get(exp_txn);
      act_fifo.get(act_txn);

      // Perform the comparison
      if (!act_txn.compare(exp_txn)) begin
        `uvm_error("SCBD", $sformatf("Mismatch detected!\nExpected: %s\nActual: %s", exp_txn.convert2string(), act_txn.convert2string()))
      end else begin
        `uvm_info("SCBD", "Transaction Match Successful!", UVM_HIGH)
      end
    end
  endtask
endclass
