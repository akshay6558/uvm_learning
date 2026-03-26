//==============================================================================
// File: axi_scoreboard_SOLUTIONS.sv
// Description: AXI Scoreboard - Compares expected transactions vs actual
//              transactions observed by the monitor. (SOLUTION)
// Phase 3 Practice: Implementing TLM exports, FIFOs, and comparison
//==============================================================================

class axi_scoreboard_SOLUTIONS extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard_SOLUTIONS)

  //----------------------------------------------------------------------------
  // TODO 1: Declare TLM Analysis FIFOs
  // Hint: We need two FIFOs parameterized with axi_seq_item.
  // One for expected data, one for actual data.
  // Name them 'expected_fifo' and 'actual_fifo'
  //----------------------------------------------------------------------------
  // SOLUTION:
  uvm_tlm_analysis_fifo #(axi_seq_item) expected_fifo;
  uvm_tlm_analysis_fifo #(axi_seq_item) actual_fifo;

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
    // SOLUTION:
    expected_fifo = new("expected_fifo", this);
    actual_fifo = new("actual_fifo", this);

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
      // SOLUTION:
      expected_fifo.get(expected_txn);
      actual_fifo.get(actual_txn);


      //------------------------------------------------------------------------
      // TODO 4: Compare the items
      // Hint: Use the built-in .compare() method provided by uvm_object.
      // If expected_txn.compare(actual_txn) is true, log a UVM_INFO MATCH message.
      // If false, log a UVM_ERROR MISMATCH message.
      //------------------------------------------------------------------------
      // SOLUTION:
      if (expected_txn.compare(actual_txn)) begin
        `uvm_info(get_type_name(), "MATCH! Transaction data is correct.", UVM_LOW)
      end else begin
        `uvm_error(get_type_name(), $sformatf("MISMATCH! Expected: %s, Actual: %s",
                                              expected_txn.convert2string(),
                                              actual_txn.convert2string()))
      end

    end
  endtask

endclass

//==============================================================================
// QUESTIONS FOR LEARNING (SOLUTIONS):
//==============================================================================
// Q1: Why use a `uvm_tlm_analysis_fifo` instead of directly implementing an `uvm_analysis_export` and writing a `write()` function?
//     Answer: Because the export's `write()` function must be non-blocking, it executes instantly and synchronously. A scoreboard usually needs to compare data later when a full "expected" and "actual" pair exists. A `uvm_tlm_analysis_fifo` automatically implements the non-blocking `write()` to store the item safely, providing a separate blocking `get()` method so the scoreboard's `run_phase` thread can wait for data at its own pace.
//
// Q2: What happens if `expected_fifo.get()` is called but the FIFO is empty?
//     Answer: The `.get()` method is blocking. The execution thread in the scoreboard's `run_phase` will suspend and wait at that line until an item is pushed into the `expected_fifo`.
//
// Q3: In this simple scoreboard, we assume expected and actual arrive in the exact same order. In a real out-of-order AXI system, what structure would you use instead of a simple FIFO?
//     Answer: An associative array (a hash map/dictionary in SystemVerilog) indexed by the transaction ID (e.g., AXI AWID or ARID). This allows you to store transactions out of order and look them up when their corresponding match arrives.
//==============================================================================
