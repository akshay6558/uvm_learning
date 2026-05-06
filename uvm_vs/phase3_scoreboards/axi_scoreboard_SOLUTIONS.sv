`include "uvm_macros.svh"
import uvm_pkg::*;

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 1: Declare two uvm_tlm_analysis_fifo parameterized with axi_seq_item
  // Name them 'exp_fifo' (for expected) and 'act_fifo' (for actual)
  uvm_tlm_analysis_fifo#(axi_seq_item) exp_fifo;
  uvm_tlm_analysis_fifo#(axi_seq_item) act_fifo;

  function new(string name = "axi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 2: Instantiate both FIFOs using new()
    exp_fifo = new("exp_fifo", this);
    act_fifo = new("act_fifo", this);
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item exp_tx, act_tx;

    forever begin
      // TODO 3: Get a transaction from 'exp_fifo' and store it in 'exp_tx'
      exp_fifo.get(exp_tx);

      // TODO 4: Get a transaction from 'act_fifo' and store it in 'act_tx'
      act_fifo.get(act_tx);

      // Compare the two transactions
      // (Assuming axi_seq_item implements a compare() function)
      // For this practice, we'll just compare the addresses
      if (exp_tx.addr != act_tx.addr) begin
        `uvm_error("SCB_FAIL", $sformatf("Mismatch! Expected Addr: 0x%0x, Actual Addr: 0x%0x", exp_tx.addr, act_tx.addr))
      end else begin
        `uvm_info("SCB_PASS", $sformatf("Match! Addr: 0x%0x", exp_tx.addr), UVM_LOW)
      end
    end
  endtask
endclass