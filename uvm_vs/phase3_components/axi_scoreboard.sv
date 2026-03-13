//==============================================================================
// File: axi_scoreboard.sv
// Description: AXI Scoreboard Component
// Author: [Your Name]
// Date: [Date]
//==============================================================================

`ifndef AXI_SCOREBOARD_SV
`define AXI_SCOREBOARD_SV

class axi_scoreboard extends uvm_scoreboard;

  //----------------------------------------------------------------------------
  // TODO 1: Declare the expected and actual analysis FIFOs
  // Hint: Use `uvm_tlm_analysis_fifo` parameterized with `axi_seq_item`
  //----------------------------------------------------------------------------

  // YOUR CODE HERE


  `uvm_component_utils(axi_scoreboard)

  // Constructor
  function new(string name = "axi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  // Build Phase
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    //--------------------------------------------------------------------------
    // TODO 2: Instantiate the analysis FIFOs
    //--------------------------------------------------------------------------
    // YOUR CODE HERE


  endfunction

  // Run Phase
  virtual task run_phase(uvm_phase phase);
    axi_seq_item exp_tr, act_tr;

    forever begin
      //------------------------------------------------------------------------
      // TODO 3: Retrieve transactions from the expected and actual FIFOs
      // Hint: Use the `get()` method
      //------------------------------------------------------------------------

      // YOUR CODE HERE


      //------------------------------------------------------------------------
      // TODO 4: Compare the transactions
      // Hint: Compare `addr`, `data` (or `rdata`), and `write_enable`
      //       Use `uvm_info` for match, `uvm_error` for mismatch
      //------------------------------------------------------------------------

      // YOUR CODE HERE


    end
  endtask

endclass

`endif
