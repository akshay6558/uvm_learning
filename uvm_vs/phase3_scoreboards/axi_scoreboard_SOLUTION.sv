//==============================================================================
// File: axi_scoreboard_SOLUTION.sv
// Description: AXI Scoreboard for Data Checking (SOLUTION)
//==============================================================================

class axi_scoreboard extends uvm_scoreboard;

  // TODO 1: Declare the analysis exports
  // Need one for master (actual) and one for slave (expected/reference)
  // Hint: uvm_analysis_export #(axi_seq_item) export_name;

  // SOLUTION
  uvm_analysis_export #(axi_seq_item) master_export;
  uvm_analysis_export #(axi_seq_item) slave_export;

  // TODO 2: Declare the analysis FIFOs
  // To buffer the transactions received from the exports
  // Hint: uvm_tlm_analysis_fifo #(axi_seq_item) fifo_name;

  // SOLUTION
  uvm_tlm_analysis_fifo #(axi_seq_item) master_fifo;
  uvm_tlm_analysis_fifo #(axi_seq_item) slave_fifo;

  // Predictor Memory (for expected results on read)
  bit [31:0] memory [int];

  `uvm_component_utils(axi_scoreboard)

  function new(string name = "axi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 3: Instantiate the exports and FIFOs
    // Hint: export_name = new("export_name", this);

    // SOLUTION
    master_export = new("master_export", this);
    slave_export  = new("slave_export", this);

    master_fifo = new("master_fifo", this);
    slave_fifo  = new("slave_fifo", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    // TODO 4: Connect the exports to the respective FIFO exports
    // Hint: export_name.connect(fifo_name.analysis_export);

    // SOLUTION
    master_export.connect(master_fifo.analysis_export);
    slave_export.connect(slave_fifo.analysis_export);
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item actual_txn;
    axi_seq_item expected_txn; // Not fully used in this simple predictive model, but good for structure

    forever begin
      // TODO 5: Retrieve transactions from the FIFOs (blocking)
      // Hint: fifo_name.get(transaction_handle);

      // SOLUTION
      master_fifo.get(actual_txn);
      // Depending on architecture, you might not always get from slave_fifo at the same time.
      // For this solution, we assume the master monitor drives the actual behavior,
      // and we use a predictor for expected data.

      // Update predictor memory on writes
      if (actual_txn.write_enable) begin
        memory[actual_txn.addr] = actual_txn.data;
        `uvm_info("SCBD", $sformatf("Predictor Write: Addr=%0h Data=%0h", actual_txn.addr, actual_txn.data), UVM_HIGH)
      end
      // Compare on reads
      else begin
        // TODO 6: Compare the transactions
        // Hint: Use if(!actual_txn.compare(expected_txn)) and report error

        // SOLUTION
        if (memory.exists(actual_txn.addr)) begin
          if (actual_txn.rdata !== memory[actual_txn.addr]) begin
             `uvm_error("SCBD_MISMATCH", $sformatf("Data mismatch at Addr=%0h! Expected=%0h, Actual=%0h",
                                                    actual_txn.addr, memory[actual_txn.addr], actual_txn.rdata))
          end else begin
             `uvm_info("SCBD_MATCH", $sformatf("Data match at Addr=%0h! Data=%0h", actual_txn.addr, actual_txn.rdata), UVM_HIGH)
          end
        end else begin
           `uvm_warning("SCBD_UNINIT", $sformatf("Read from uninitialized address Addr=%0h, Actual=%0h", actual_txn.addr, actual_txn.rdata))
        end
      end

    end
  endtask

endclass
