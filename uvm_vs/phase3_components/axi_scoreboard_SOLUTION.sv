//==============================================================================
// File: axi_scoreboard_SOLUTION.sv
// Description: Reference solution for AXI Scoreboard Component
//==============================================================================

`ifndef AXI_SCOREBOARD_SOLUTION_SV
`define AXI_SCOREBOARD_SOLUTION_SV

class axi_scoreboard_SOLUTION extends uvm_scoreboard;

  //----------------------------------------------------------------------------
  // TODO 1 SOLUTION: Declare the expected and actual analysis FIFOs
  //----------------------------------------------------------------------------
  uvm_tlm_analysis_fifo#(axi_seq_item) exp_fifo;
  uvm_tlm_analysis_fifo#(axi_seq_item) act_fifo;

  `uvm_component_utils(axi_scoreboard_SOLUTION)

  // Constructor
  function new(string name = "axi_scoreboard_SOLUTION", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  // Build Phase
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    //--------------------------------------------------------------------------
    // TODO 2 SOLUTION: Instantiate the analysis FIFOs
    //--------------------------------------------------------------------------
    exp_fifo = new("exp_fifo", this);
    act_fifo = new("act_fifo", this);
  endfunction

  // Run Phase
  virtual task run_phase(uvm_phase phase);
    axi_seq_item exp_tr, act_tr;

    forever begin
      //------------------------------------------------------------------------
      // TODO 3 SOLUTION: Retrieve transactions from the expected and actual FIFOs
      //------------------------------------------------------------------------
      exp_fifo.get(exp_tr);
      act_fifo.get(act_tr);

      //------------------------------------------------------------------------
      // TODO 4 SOLUTION: Compare the transactions
      //------------------------------------------------------------------------
      if (exp_tr.write_enable == act_tr.write_enable &&
          exp_tr.addr == act_tr.addr &&
          (exp_tr.write_enable ? (exp_tr.data == act_tr.data) : (exp_tr.rdata == act_tr.rdata))) begin
        `uvm_info("SCB", $sformatf("MATCH! Addr=%0h", exp_tr.addr), UVM_LOW)
      end else begin
        `uvm_error("SCB", $sformatf("MISMATCH! Expected: Addr=%0h, Write=%0b Actual: Addr=%0h, Write=%0b",
                                    exp_tr.addr, exp_tr.write_enable, act_tr.addr, act_tr.write_enable))
      end
    end
  endtask

endclass

`endif
