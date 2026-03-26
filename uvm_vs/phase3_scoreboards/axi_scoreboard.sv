//==============================================================================
// File: axi_scoreboard.sv
// Description: AXI Scoreboard for Data Checking
// Author: [Your Name]
// Date: [Current Date]
//==============================================================================

class axi_scoreboard extends uvm_scoreboard;

  // TODO 1: Declare the analysis exports
  // Need one for master (actual) and one for slave (expected/reference)
  // Hint: uvm_analysis_export #(axi_seq_item) export_name;

  // YOUR CODE HERE


  // TODO 2: Declare the analysis FIFOs
  // To buffer the transactions received from the exports
  // Hint: uvm_tlm_analysis_fifo #(axi_seq_item) fifo_name;

  // YOUR CODE HERE


  `uvm_component_utils(axi_scoreboard)

  function new(string name = "axi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 3: Instantiate the exports and FIFOs
    // Hint: export_name = new("export_name", this);

    // YOUR CODE HERE

  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    // TODO 4: Connect the exports to the respective FIFO exports
    // Hint: export_name.connect(fifo_name.analysis_export);

    // YOUR CODE HERE

  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item actual_txn;
    axi_seq_item expected_txn;

    forever begin
      // TODO 5: Retrieve transactions from the FIFOs (blocking)
      // Hint: fifo_name.get(transaction_handle);

      // YOUR CODE HERE


      // TODO 6: Compare the transactions
      // Hint: Use if(!actual_txn.compare(expected_txn)) and report error
      // Note: In a real scoreboard, you might only check data on reads,
      // and update an internal predictor model on writes.

      // YOUR CODE HERE


    end
  endtask

endclass
