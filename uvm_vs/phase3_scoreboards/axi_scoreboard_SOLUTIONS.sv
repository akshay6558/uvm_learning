`ifndef AXI_SCOREBOARD_SOLUTIONS_SV
`define AXI_SCOREBOARD_SOLUTIONS_SV

class axi_scoreboard_SOLUTIONS extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard_SOLUTIONS)

  // SOLUTION 1: Declare Analysis Exports
  uvm_analysis_export #(axi_seq_item) master_export;
  uvm_analysis_export #(axi_seq_item) slave_export;

  // SOLUTION 2: Declare TLM Analysis FIFOs
  uvm_tlm_analysis_fifo #(axi_seq_item) master_fifo;
  uvm_tlm_analysis_fifo #(axi_seq_item) slave_fifo;

  int match_count;
  int mismatch_count;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    match_count = 0;
    mismatch_count = 0;
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // SOLUTION 3: Instantiate Exports and FIFOs
    master_export = new("master_export", this);
    slave_export  = new("slave_export", this);

    master_fifo   = new("master_fifo", this);
    slave_fifo    = new("slave_fifo", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    // SOLUTION 4: Connect Exports to FIFOs
    master_export.connect(master_fifo.analysis_export);
    slave_export.connect(slave_fifo.analysis_export);
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item master_txn;
    axi_seq_item slave_txn;

    forever begin
      // SOLUTION 5: Comparison logic

      // Get transaction from master (expected)
      master_fifo.get(master_txn);

      // Get transaction from slave (actual)
      slave_fifo.get(slave_txn);

      // Basic comparison (assuming axi_seq_item implements do_compare)
      // Alternatively, you can compare specific fields manually
      if (master_txn.compare(slave_txn)) begin
         `uvm_info("SCB_MATCH", $sformatf("Match found for Addr: 'h%0h", master_txn.addr), UVM_HIGH)
         match_count++;
      end else begin
         `uvm_error("SCB_MISMATCH", $sformatf("Mismatch detected!\nExpected (Master): \n%s\nActual (Slave): \n%s",
                                              master_txn.sprint(), slave_txn.sprint()))
         mismatch_count++;
      end

    end
  endtask

  function void report_phase(uvm_phase phase);
    super.report_phase(phase);
    `uvm_info(get_type_name(), "---------------------------------------", UVM_NONE)
    `uvm_info(get_type_name(), "         SCOREBOARD RESULTS            ", UVM_NONE)
    `uvm_info(get_type_name(), "---------------------------------------", UVM_NONE)
    `uvm_info(get_type_name(), $sformatf(" Total Matches    : %0d", match_count), UVM_NONE)
    `uvm_info(get_type_name(), $sformatf(" Total Mismatches : %0d", mismatch_count), UVM_NONE)
    `uvm_info(get_type_name(), "---------------------------------------", UVM_NONE)

    if (mismatch_count > 0) begin
      `uvm_error(get_type_name(), "TEST FAILED: Data mismatches detected.")
    end
  endfunction

endclass : axi_scoreboard_SOLUTIONS

`endif
