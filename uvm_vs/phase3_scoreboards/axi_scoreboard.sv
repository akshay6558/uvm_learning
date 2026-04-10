`ifndef AXI_SCOREBOARD_SV
`define AXI_SCOREBOARD_SV

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 1: Declare TLM Analysis Exports (or IMPs) to receive transactions
  // - Typically, you have one for the Master Agent (expected data)
  // - And one for the Slave Agent (actual/observed data)
  // uvm_analysis_export #(axi_seq_item) master_export;
  // uvm_analysis_export #(axi_seq_item) slave_export;

  // TODO 2: Declare TLM Analysis FIFOs to buffer received transactions
  // - These are needed because transactions arrive at different times
  // uvm_tlm_analysis_fifo #(axi_seq_item) master_fifo;
  // uvm_tlm_analysis_fifo #(axi_seq_item) slave_fifo;

  // Statistics counters
  int match_count;
  int mismatch_count;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    match_count = 0;
    mismatch_count = 0;
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 3: Instantiate Exports and FIFOs
    // master_export = new("master_export", this);
    // ...
    // master_fifo = new("master_fifo", this);
    // ...
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    // TODO 4: Connect the Exports to the FIFOs
    // master_export.connect(master_fifo.analysis_export);
    // slave_export.connect(slave_fifo.analysis_export);
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item master_txn;
    axi_seq_item slave_txn;

    forever begin
      // TODO 5: Implement comparison logic
      // - Block and wait for transactions to arrive in BOTH FIFOs
      // master_fifo.get(master_txn);
      // slave_fifo.get(slave_txn);

      // - Compare the relevant fields (e.g., address, data, response)
      // if (master_txn.compare(slave_txn)) begin
      //    `uvm_info("SCB_MATCH", "Transactions match!", UVM_MEDIUM)
      //    match_count++;
      // end else begin
      //    `uvm_error("SCB_MISMATCH", $sformatf("Mismatch! Master: %s \n Slave: %s", master_txn.convert2string(), slave_txn.convert2string()))
      //    mismatch_count++;
      // end

    end
  endtask

  function void report_phase(uvm_phase phase);
    super.report_phase(phase);
    `uvm_info(get_type_name(), $sformatf("Scoreboard Report: %0d Matches, %0d Mismatches", match_count, mismatch_count), UVM_LOW)
  endfunction

endclass : axi_scoreboard

`endif
