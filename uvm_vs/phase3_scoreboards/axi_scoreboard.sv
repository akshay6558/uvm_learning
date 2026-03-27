//==============================================================================
// File: axi_scoreboard.sv
// Description: UVM Scoreboard for verifying AXI data integrity
//==============================================================================

class axi_scoreboard extends uvm_scoreboard;

  //----------------------------------------------------------------------------
  // TODO 1: Declare UVM Component Utility macro
  // Hint: Use `uvm_component_utils()
  //----------------------------------------------------------------------------
  // YOUR CODE HERE


  //----------------------------------------------------------------------------
  // TODO 2: Declare TLM Analysis FIFOs
  // Hint: One for the master agent (writes), one for the slave agent (reads)
  //       Type should be `uvm_tlm_analysis_fifo #(axi_seq_item)`
  //----------------------------------------------------------------------------
  // YOUR CODE HERE


  //----------------------------------------------------------------------------
  // TODO 3: Declare a reference memory array
  // Hint: Use an associative array of 32-bit data indexed by 32-bit address
  //----------------------------------------------------------------------------
  // YOUR CODE HERE


  // Variables for tracking statistics
  int num_matches = 0;
  int num_mismatches = 0;

  //----------------------------------------------------------------------------
  // Constructor
  //----------------------------------------------------------------------------
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  //----------------------------------------------------------------------------
  // TODO 4: build_phase
  // Hint: Call super.build_phase(), then create() both of your FIFOs
  //----------------------------------------------------------------------------
  virtual function void build_phase(uvm_phase phase);
    // YOUR CODE HERE


  endfunction

  //----------------------------------------------------------------------------
  // TODO 5: run_phase
  // Hint: Use a fork/join block with two forever loops.
  // Loop 1: get() from master FIFO. If it's a write, store data in ref_memory.
  // Loop 2: get() from slave FIFO. If it's a read, compare with ref_memory.
  //----------------------------------------------------------------------------
  virtual task run_phase(uvm_phase phase);
    // You'll need variables to hold the popped items
    // axi_seq_item m_item, s_item;

    // YOUR CODE HERE


  endtask

  //----------------------------------------------------------------------------
  // TODO 6: report_phase
  // Hint: Print the summary statistics (num_matches, num_mismatches)
  //       If mismatches > 0, issue a `uvm_error
  //----------------------------------------------------------------------------
  virtual function void report_phase(uvm_phase phase);
    // YOUR CODE HERE


  endfunction

endclass
