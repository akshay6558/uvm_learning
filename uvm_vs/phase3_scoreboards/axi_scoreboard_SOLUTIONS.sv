//==============================================================================
// File: axi_scoreboard_SOLUTIONS.sv
// Description: Basic AXI Scoreboard (SOLUTIONS)
//==============================================================================

class axi_scoreboard extends uvm_scoreboard;

  //----------------------------------------------------------------------------
  // TODO 5: Declare two analysis FIFOs to receive transactions
  //----------------------------------------------------------------------------
  uvm_tlm_analysis_fifo #(axi_seq_item) exp_fifo;
  uvm_tlm_analysis_fifo #(axi_seq_item) act_fifo;

  `uvm_component_utils(axi_scoreboard)

  function new(string name = "axi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    //----------------------------------------------------------------------------
    // TODO 6: Instantiate the two FIFOs
    //----------------------------------------------------------------------------
    exp_fifo = new("exp_fifo", this);
    act_fifo = new("act_fifo", this);
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item exp_tr, act_tr;

    forever begin
      //----------------------------------------------------------------------------
      // TODO 7: Get transactions from both FIFOs
      //----------------------------------------------------------------------------
      exp_fifo.get(exp_tr);
      act_fifo.get(act_tr);

      //----------------------------------------------------------------------------
      // TODO 8: Compare the transactions
      //----------------------------------------------------------------------------
      if (!exp_tr.compare(act_tr)) begin
        `uvm_error("SCOREBOARD", $sformatf("Mismatch detected!\nExpected: %s\nActual:   %s", exp_tr.convert2string(), act_tr.convert2string()))
      end else begin
        `uvm_info("SCOREBOARD", $sformatf("Match successful for address 0x%0h", exp_tr.addr), UVM_MEDIUM)
      end
    end
  endtask

endclass
