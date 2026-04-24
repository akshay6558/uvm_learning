//==============================================================================
// File: axi_scoreboard.sv
// Description: Basic AXI Scoreboard
//==============================================================================

class axi_scoreboard extends uvm_scoreboard;

  //----------------------------------------------------------------------------
  // TODO 5: Declare two analysis FIFOs to receive transactions
  // Hint: Use uvm_tlm_analysis_fifo parameterized with axi_seq_item.
  // Name them 'exp_fifo' (expected) and 'act_fifo' (actual).
  //----------------------------------------------------------------------------

  // YOUR CODE HERE


  `uvm_component_utils(axi_scoreboard)

  function new(string name = "axi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    //----------------------------------------------------------------------------
    // TODO 6: Instantiate the two FIFOs
    //----------------------------------------------------------------------------

    // YOUR CODE HERE


  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item exp_tr, act_tr;

    forever begin
      //----------------------------------------------------------------------------
      // TODO 7: Get transactions from both FIFOs
      // Hint: Use the get() method on both exp_fifo and act_fifo. This blocks
      // until a transaction is available in both.
      //----------------------------------------------------------------------------

      // YOUR CODE HERE


      //----------------------------------------------------------------------------
      // TODO 8: Compare the transactions
      // Hint: Assuming the sequence item has a compare() method, check if they match.
      // If not, print an error. If they do, print an info message.
      //----------------------------------------------------------------------------

      // YOUR CODE HERE


    end
  endtask

endclass
