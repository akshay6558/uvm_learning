//==============================================================================
// File: axi_scoreboard_solution.sv
// Description: UVM Scoreboard for verifying AXI data integrity (SOLUTION)
//==============================================================================

class axi_scoreboard extends uvm_scoreboard;

  //----------------------------------------------------------------------------
  // TODO 1: Declare UVM Component Utility macro
  //----------------------------------------------------------------------------
  `uvm_component_utils(axi_scoreboard)

  //----------------------------------------------------------------------------
  // TODO 2: Declare TLM Analysis FIFOs
  //----------------------------------------------------------------------------
  uvm_tlm_analysis_fifo #(axi_seq_item) master_fifo;
  uvm_tlm_analysis_fifo #(axi_seq_item) slave_fifo;

  //----------------------------------------------------------------------------
  // TODO 3: Declare a reference memory array
  //----------------------------------------------------------------------------
  bit [31:0] ref_memory [bit [31:0]];

  // Variables for tracking statistics
  int num_matches = 0;
  int num_mismatches = 0;

  //----------------------------------------------------------------------------
  // Constructor
  //----------------------------------------------------------------------------
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  //----------------------------------------------------------------------------
  // TODO 4: build_phase
  //----------------------------------------------------------------------------
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    master_fifo = new("master_fifo", this);
    slave_fifo  = new("slave_fifo", this);
  endfunction

  //----------------------------------------------------------------------------
  // TODO 5: run_phase
  //----------------------------------------------------------------------------
  virtual task run_phase(uvm_phase phase);
    axi_seq_item m_item, s_item;

    fork
      // Thread 1: Process Master Writes (Predictor)
      forever begin
        master_fifo.get(m_item);
        if (m_item.write_enable == 1) begin
          ref_memory[m_item.addr] = m_item.data;
          `uvm_info("SCB_WRITE", $sformatf("Stored Write: Addr=%0h, Data=%0h", m_item.addr, m_item.data), UVM_MEDIUM)
        end
      end

      // Thread 2: Process Slave Reads (Comparator)
      forever begin
        slave_fifo.get(s_item);
        if (s_item.write_enable == 0) begin
          if (ref_memory.exists(s_item.addr)) begin
            // Data comparison
            if (ref_memory[s_item.addr] == s_item.rdata) begin
              `uvm_info("SCB_MATCH", $sformatf("MATCH: Addr=%0h, Data=%0h", s_item.addr, s_item.rdata), UVM_MEDIUM)
              num_matches++;
            end else begin
              `uvm_error("SCB_MISMATCH", $sformatf("MISMATCH: Addr=%0h, Expected=%0h, Actual=%0h",
                         s_item.addr, ref_memory[s_item.addr], s_item.rdata))
              num_mismatches++;
            end
          end else begin
            `uvm_error("SCB_UNINITIALIZED", $sformatf("Read from uninitialized address: %0h", s_item.addr))
            num_mismatches++;
          end
        end
      end
    join
  endtask

  //----------------------------------------------------------------------------
  // TODO 6: report_phase
  //----------------------------------------------------------------------------
  virtual function void report_phase(uvm_phase phase);
    super.report_phase(phase);

    `uvm_info("SCB_REPORT", "=======================================", UVM_NONE)
    `uvm_info("SCB_REPORT", "         SCOREBOARD SUMMARY          ", UVM_NONE)
    `uvm_info("SCB_REPORT", "=======================================", UVM_NONE)
    `uvm_info("SCB_REPORT", $sformatf(" Total Matches:    %0d", num_matches), UVM_NONE)
    `uvm_info("SCB_REPORT", $sformatf(" Total Mismatches: %0d", num_mismatches), UVM_NONE)
    `uvm_info("SCB_REPORT", "=======================================", UVM_NONE)

    if (num_mismatches > 0) begin
      `uvm_error("TEST_FAIL", "Test finished with data mismatches!")
    end else if (num_matches > 0) begin
      `uvm_info("TEST_PASS", "All data comparisons matched successfully!", UVM_NONE)
    end else begin
      `uvm_warning("TEST_EMPTY", "No read transactions were compared!")
    end
  endfunction

endclass
