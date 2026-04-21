//==============================================================================
// File: axi_scoreboard_SOLUTIONS.sv
// Description: AXI Scoreboard for verifying transactions (SOLUTION)
//==============================================================================

class axi_scoreboard extends uvm_scoreboard;

  //----------------------------------------------------------------------------
  // TODO 1: Declare two uvm_tlm_analysis_fifo objects.
  // One for expected transactions (exp_fifo) and one for actual (act_fifo)
  // Both should be parameterized with axi_seq_item
  //----------------------------------------------------------------------------

  uvm_tlm_analysis_fifo #(axi_seq_item) exp_fifo;
  uvm_tlm_analysis_fifo #(axi_seq_item) act_fifo;


  `uvm_component_utils(axi_scoreboard)

  function new(string name = "axi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    //--------------------------------------------------------------------------
    // TODO 2: Create the two FIFOs using the new() constructor
    //--------------------------------------------------------------------------

    exp_fifo = new("exp_fifo", this);
    act_fifo = new("act_fifo", this);
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item exp_item, act_item;

    forever begin
      //------------------------------------------------------------------------
      // TODO 3: Get items from both FIFOs.
      // Use the .get() method to retrieve the next transaction from each FIFO.
      //------------------------------------------------------------------------

      exp_fifo.get(exp_item);
      act_fifo.get(act_item);

      //------------------------------------------------------------------------
      // TODO 4: Compare the items.
      // Use the exp_item.compare(act_item) method.
      // If it returns 0 (false), use `uvm_error to flag a mismatch.
      //------------------------------------------------------------------------

      if (!exp_item.compare(act_item)) begin
        `uvm_error("SCB_MISMATCH", $sformatf("Expected: %s \nActual: %s", exp_item.sprint(), act_item.sprint()))
      end else begin
         `uvm_info("SCB_MATCH", "Transactions matched successfully", UVM_HIGH)
      end

    end
  endtask

endclass
