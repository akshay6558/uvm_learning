//==============================================================================
// File: axi_scoreboard.sv
// Description: AXI Scoreboard - Checks data integrity
// Author: [Your Name]
// Date: [Current Date]
//==============================================================================

// Macro needed to create multiple analysis exports in one component
`uvm_analysis_imp_decl(_expected)
`uvm_analysis_imp_decl(_actual)

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  //----------------------------------------------------------------------------
  // TODO 4: Declare TLM IMP Ports
  // Hint: You need two ports. One for expected data (from Master Monitor),
  //       One for actual data (from Slave Monitor).
  //       Use the decl suffixes: _expected and _actual
  //----------------------------------------------------------------------------

  // YOUR CODE HERE


  //----------------------------------------------------------------------------
  // TODO 5: Declare a data structure to hold expected transactions
  // Hint: Try using an associative array keyed by address
  //----------------------------------------------------------------------------

  // YOUR CODE HERE


  // Constructor
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  // Build Phase
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // Create ports
    // expected_export = new("expected_export", this);
    // actual_export = new("actual_export", this);
  endfunction

  // Implementation function for expected data (Master Monitor)
  virtual function void write_expected(axi_seq_item trans);
    // Store expected transaction based on address
    `uvm_info("SCB", $sformatf("Storing expected WRITE at addr 0x%0h, Data: 0x%0h", trans.addr, trans.data), UVM_MEDIUM)
    // Add logic to store in your data structure
  endfunction

  // Implementation function for actual data (Slave/Memory Monitor)
  virtual function void write_actual(axi_seq_item trans);
    axi_seq_item expected_trans;

    //--------------------------------------------------------------------------
    // TODO 6: Implement checking logic
    // 1. Check if the address exists in your expected data structure
    // 2. If it does, compare the actual data with the expected data
    // 3. Delete the entry from the data structure after checking
    // 4. Report UVM_ERROR if mismatch, UVM_INFO if match
    //--------------------------------------------------------------------------

    // YOUR CODE HERE

  endfunction

  // Check Phase (Runs at the very end to check for dangling transactions)
  virtual function void check_phase(uvm_phase phase);
    // Add logic to report error if data structure is not empty
  endfunction

endclass
