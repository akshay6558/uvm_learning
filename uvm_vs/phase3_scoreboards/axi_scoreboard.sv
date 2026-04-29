//==============================================================================
// File: axi_scoreboard.sv
// Description: AXI Scoreboard for verifying expected vs actual data
//==============================================================================

//------------------------------------------------------------------------------
// TODO 5: Declare the analysis imp macros for handling two inputs
// Hint: `uvm_analysis_imp_decl(_expected)
//       `uvm_analysis_imp_decl(_actual)
//------------------------------------------------------------------------------
// YOUR CODE HERE


class axi_scoreboard extends uvm_scoreboard;

  //----------------------------------------------------------------------------
  // TODO 6: Declare the analysis imp ports
  // Hint: uvm_analysis_imp_expected#(axi_seq_item, axi_scoreboard) exp_port;
  //       uvm_analysis_imp_actual#(axi_seq_item, axi_scoreboard) act_port;
  //----------------------------------------------------------------------------
  // YOUR CODE HERE


  // Memory model to store expected data (associative array)
  bit [31:0] mem_model [bit[31:0]];

  `uvm_component_utils(axi_scoreboard)

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    //--------------------------------------------------------------------------
    // TODO 7: Instantiate the analysis imp ports
    //--------------------------------------------------------------------------
    // YOUR CODE HERE

  endfunction

  //----------------------------------------------------------------------------
  // TODO 8: Implement the write_expected and write_actual methods
  // Hint: In write_expected, update mem_model with txn.data at txn.addr if it's a write.
  //       In write_actual, compare act_txn.data with mem_model[act_txn.addr] if it's a read.
  //----------------------------------------------------------------------------

  // virtual function void write_expected(axi_seq_item txn);
  // YOUR CODE HERE
  // endfunction

  // virtual function void write_actual(axi_seq_item act_txn);
  // YOUR CODE HERE
  // endfunction

endclass
