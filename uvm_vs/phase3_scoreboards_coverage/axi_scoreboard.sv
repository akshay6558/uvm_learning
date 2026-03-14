`ifndef AXI_SCOREBOARD_SV
`define AXI_SCOREBOARD_SV

// include transaction type
// `include "../phase1_foundation/axi_seq_item.sv"

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 1: Declare two uvm_tlm_analysis_fifo objects parameterized with axi_seq_item
  // Name them m_master_fifo and m_slave_fifo
  // ...

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 2: Create the two fifos using the new constructor
    // Example: m_master_fifo = new("m_master_fifo", this);
    // ...
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item master_tx, slave_tx;

    // TODO 3: Implement the forever loop to get transactions and compare them
    // 1. Get transaction from m_master_fifo into master_tx
    // 2. Get transaction from m_slave_fifo into slave_tx
    // 3. Compare their fields (e.g., addr, wdata, write_enable)
    // 4. Use `uvm_info or `uvm_error to report the result
    /*
    forever begin
      // ...
    end
    */
  endtask

endclass
`endif
