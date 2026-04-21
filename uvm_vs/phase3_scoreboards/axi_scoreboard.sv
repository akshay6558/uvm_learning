//==============================================================================
// File: axi_scoreboard.sv
// Description: AXI Scoreboard for verifying transactions
//==============================================================================

class axi_scoreboard extends uvm_scoreboard;

  //----------------------------------------------------------------------------
  // TODO 1: Declare two uvm_tlm_analysis_fifo objects.
  // One for expected transactions (exp_fifo) and one for actual (act_fifo)
  // Both should be parameterized with axi_seq_item
  //----------------------------------------------------------------------------

  // YOUR CODE HERE
  // ... exp_fifo;
  // ... act_fifo;


  `uvm_component_utils(axi_scoreboard)

  function new(string name = "axi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    //--------------------------------------------------------------------------
    // TODO 2: Create the two FIFOs using the new() constructor
    //--------------------------------------------------------------------------

    // YOUR CODE HERE
    // exp_fifo = ...
    // act_fifo = ...
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item exp_item, act_item;

    forever begin
      //------------------------------------------------------------------------
      // TODO 3: Get items from both FIFOs.
      // Use the .get() method to retrieve the next transaction from each FIFO.
      //------------------------------------------------------------------------

      // YOUR CODE HERE

      //------------------------------------------------------------------------
      // TODO 4: Compare the items.
      // Use the exp_item.compare(act_item) method.
      // If it returns 0 (false), use `uvm_error to flag a mismatch.
      //------------------------------------------------------------------------

      // YOUR CODE HERE

    end
  endtask

endclass
