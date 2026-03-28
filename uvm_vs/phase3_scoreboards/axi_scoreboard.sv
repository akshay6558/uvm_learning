//==============================================================================
// File: axi_scoreboard.sv
// Description: AXI Scoreboard - Predicts and compares transactions
// Author: [Your Name]
// Date: [Current Date]
//==============================================================================

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  //----------------------------------------------------------------------------
  // TODO 2.1: Declare Analysis Export
  // Declare a uvm_analysis_imp parameterized with axi_seq_item and axi_scoreboard
  // named 'item_collected_export'
  //----------------------------------------------------------------------------
  // YOUR CODE HERE


  //----------------------------------------------------------------------------
  // Memory Model for Prediction
  //----------------------------------------------------------------------------
  int expected_memory[int]; // Associative array mapping address to data


  //----------------------------------------------------------------------------
  // Constructor
  //----------------------------------------------------------------------------
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction


  //----------------------------------------------------------------------------
  // Build Phase: Instantiate Export
  //----------------------------------------------------------------------------
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    //--------------------------------------------------------------------------
    // TODO 2.2: Instantiate the export
    // Use new() to create item_collected_export
    //--------------------------------------------------------------------------
    // YOUR CODE HERE

  endfunction


  //----------------------------------------------------------------------------
  // TODO 2.3: Implement the write() method required by uvm_analysis_imp
  // When the monitor calls ap.write(), this function executes immediately.
  //
  // Tasks:
  // 1. Check if the item is a write or a read.
  // 2. If WRITE: Store the data in expected_memory at the given address.
  // 3. If READ: Compare the actual rdata with the expected data in memory.
  //             Use uvm_error if there's a mismatch, uvm_info if it matches.
  //----------------------------------------------------------------------------

  virtual function void write(axi_seq_item item);

    // YOUR CODE HERE

    // Example pseudocode:
    // if (item.write_enable) begin
    //   // Update golden model (predictor)
    //   expected_memory[item.addr] = item.wdata;
    //   `uvm_info(get_type_name(), "Saved Write to Model", UVM_HIGH)
    // end else begin
    //   // Compare read data against golden model (comparator)
    //   if (expected_memory.exists(item.addr)) begin
    //     // check if item.rdata matches expected_memory[item.addr]
    //     // emit pass/fail messages
    //   end else begin
    //     // warning: reading uninitialized address
    //   end
    // end

  endfunction

endclass
