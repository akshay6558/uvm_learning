//==============================================================================
// File: axi_scoreboard.sv
// Description: AXI Scoreboard - Compares expected transactions vs actual
//              transactions observed by the monitor.
// Phase 3 Practice: Implementing TLM exports, FIFOs, and comparison
//==============================================================================

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  //----------------------------------------------------------------------------
  // TODO 1: Declare TLM Analysis FIFOs
  // Hint: We need two FIFOs parameterized with axi_seq_item.
  // One for expected data, one for actual data.
  // Name them 'expected_fifo' and 'actual_fifo'
  //----------------------------------------------------------------------------
  // YOUR CODE HERE


  //----------------------------------------------------------------------------
  // Constructor
  //----------------------------------------------------------------------------
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  //----------------------------------------------------------------------------
  // Build Phase: Create the FIFOs
  //----------------------------------------------------------------------------
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    //--------------------------------------------------------------------------
    // TODO 2: Create the FIFO instances
    // Hint: expected_fifo = new("expected_fifo", this);
    //       actual_fifo = new("actual_fifo", this);
    //--------------------------------------------------------------------------
    // YOUR CODE HERE

  endfunction

  //----------------------------------------------------------------------------
  // Run Phase: Comparison Loop
  //----------------------------------------------------------------------------
  virtual task run_phase(uvm_phase phase);
    axi_seq_item expected_txn;
    axi_seq_item actual_txn;

    forever begin
      //------------------------------------------------------------------------
      // TODO 3: Get items from the FIFOs
      // Hint: Use the blocking .get() method on both FIFOs.
      // E.g., expected_fifo.get(expected_txn);
      //------------------------------------------------------------------------
      // YOUR CODE HERE



      //------------------------------------------------------------------------
      // TODO 4: Compare the items
      // Hint: Use the built-in .compare() method provided by uvm_object.
      // If expected_txn.compare(actual_txn) is true, log a UVM_INFO MATCH message.
      // If false, log a UVM_ERROR MISMATCH message.
      //------------------------------------------------------------------------
      // YOUR CODE HERE


    end
  endtask

endclass

//==============================================================================
// QUESTIONS FOR LEARNING:
//==============================================================================
// Q1: Why use a `uvm_tlm_analysis_fifo` instead of directly implementing an `uvm_analysis_export` and writing a `write()` function?
//     Answer:
//
// Q2: What happens if `expected_fifo.get()` is called but the FIFO is empty?
//     Answer:
//
// Q3: In this simple scoreboard, we assume expected and actual arrive in the exact same order. In a real out-of-order AXI system, what structure would you use instead of a simple FIFO?
//     Answer:
//==============================================================================
