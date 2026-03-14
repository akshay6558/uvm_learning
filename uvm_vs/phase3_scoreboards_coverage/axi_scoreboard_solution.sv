`ifndef AXI_SCOREBOARD_SOLUTION_SV
`define AXI_SCOREBOARD_SOLUTION_SV

// include transaction type
// `include "../phase1_foundation/axi_seq_item.sv"

class axi_scoreboard_solution extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard_solution)

  // TODO 1: Declare two uvm_tlm_analysis_fifo objects parameterized with axi_seq_item
  // Name them m_master_fifo and m_slave_fifo
  uvm_tlm_analysis_fifo #(axi_seq_item) m_master_fifo;
  uvm_tlm_analysis_fifo #(axi_seq_item) m_slave_fifo;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 2: Create the two fifos using the new constructor
    m_master_fifo = new("m_master_fifo", this);
    m_slave_fifo  = new("m_slave_fifo", this);
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item master_tx, slave_tx;

    // TODO 3: Implement the forever loop to get transactions and compare them
    forever begin
      // 1. Get transaction from m_master_fifo into master_tx
      m_master_fifo.get(master_tx);

      // 2. Get transaction from m_slave_fifo into slave_tx
      m_slave_fifo.get(slave_tx);

      // 3. Compare their fields (e.g., addr, wdata, write_enable)
      // 4. Use `uvm_info or `uvm_error to report the result
      if (master_tx.write_enable) begin
        // Write Check
        if (master_tx.addr == slave_tx.addr && master_tx.wdata == slave_tx.wdata) begin
          `uvm_info("SCB_PASS", $sformatf("WRITE Match: Addr=%0h Data=%0h", master_tx.addr, master_tx.wdata), UVM_LOW)
        end else begin
          `uvm_error("SCB_FAIL", $sformatf("WRITE Mismatch! Master: Addr=%0h Data=%0h | Slave: Addr=%0h Data=%0h",
            master_tx.addr, master_tx.wdata, slave_tx.addr, slave_tx.wdata))
        end
      end else begin
        // Read Check
        if (master_tx.addr == slave_tx.addr && master_tx.rdata == slave_tx.rdata) begin
          `uvm_info("SCB_PASS", $sformatf("READ Match: Addr=%0h Data=%0h", master_tx.addr, master_tx.rdata), UVM_LOW)
        end else begin
          `uvm_error("SCB_FAIL", $sformatf("READ Mismatch! Master: Addr=%0h Data=%0h | Slave: Addr=%0h Data=%0h",
            master_tx.addr, master_tx.rdata, slave_tx.addr, slave_tx.rdata))
        end
      end
    end
  endtask

endclass
`endif
