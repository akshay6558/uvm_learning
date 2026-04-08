class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // Analysis implementation port to receive transactions from monitor
  // This macro defines a write method we must implement
  uvm_analysis_imp#(axi_seq_item, axi_scoreboard) item_collected_export;

  // Expected Memory Model (associative array mapping address to data)
  bit [31:0] expected_mem [*];

  // Statistics counters
  int num_writes = 0;
  int num_reads = 0;
  int num_matches = 0;
  int num_mismatches = 0;

  // Constructor
  function new(string name = "axi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  // Build Phase
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 1: Create the analysis export
    // item_collected_export = ...
  endfunction

  // The write method - called whenever monitor calls port.write(trans)
  virtual function void write(axi_seq_item trans);
    // TODO 2: Handle Write Transactions
    // If it's a write, store the data in our expected_mem model
    // Update num_writes counter
    // Print a debug message showing what was written and where

    // TODO 3: Handle Read Transactions
    // If it's a read, check if the address exists in expected_mem
    // If it does, compare the expected data with trans.rdata
    // Update matches/mismatches counters accordingly
    // Print pass/fail messages
    // Update num_reads counter
  endfunction

  // Report Phase - summarize results
  virtual function void report_phase(uvm_phase phase);
    super.report_phase(phase);

    // TODO 4: Print a summary report showing:
    // - Total writes
    // - Total reads
    // - Number of matches
    // - Number of mismatches
    // Use `uvm_info
  endfunction

endclass
