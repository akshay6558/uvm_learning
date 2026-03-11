`ifndef AXI_SCOREBOARD_SOLUTION_SV
`define AXI_SCOREBOARD_SOLUTION_SV

// AXI Scoreboard for verifying Write and Read data integrity
class axi_scoreboard_solution extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard_solution)

  // --------------------------------------------------------
  // TODO 1: Declare Analysis Exports - SOLUTION
  // --------------------------------------------------------
  uvm_tlm_analysis_fifo #(axi_seq_item) m_master_fifo;
  uvm_tlm_analysis_fifo #(axi_slave_seq_item) m_slave_fifo;

  // Associative array to act as our memory model (Address -> Data)
  bit [31:0] memory_model[bit[31:0]];

  // Statistics counters
  int num_writes;
  int num_reads;
  int num_errors;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    num_writes = 0;
    num_reads = 0;
    num_errors = 0;
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // --------------------------------------------------------
    // TODO 2: Instantiate Analysis FIFOs - SOLUTION
    // --------------------------------------------------------
    m_master_fifo = new("m_master_fifo", this);
    m_slave_fifo = new("m_slave_fifo", this);
  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item m_trans;
    axi_slave_seq_item s_trans;

    // We use a forever loop to continuously check for new transactions
    forever begin
      // --------------------------------------------------------
      // TODO 3: Get Master Transaction - SOLUTION
      // --------------------------------------------------------
      m_master_fifo.get(m_trans);

      // Process the transaction
      if (m_trans.write_enable) begin
        // --------------------------------------------------------
        // TODO 4: Update Memory Model on Writes - SOLUTION
        // --------------------------------------------------------
        memory_model[m_trans.addr] = m_trans.wdata;

        `uvm_info("SCB_WRITE", $sformatf("Stored %0h at address %0h", m_trans.wdata, m_trans.addr), UVM_LOW)
        num_writes++;
      end
      else begin
        // It's a Read transaction. We need to wait for the Slave's response to check the data.

        // --------------------------------------------------------
        // TODO 5: Get Slave Response - SOLUTION
        // --------------------------------------------------------
        m_slave_fifo.get(s_trans);

        // --------------------------------------------------------
        // TODO 6: Compare Read Data - SOLUTION
        // --------------------------------------------------------
        bit [31:0] expected_data;
        if (memory_model.exists(m_trans.addr)) begin
           expected_data = memory_model[m_trans.addr];
        end else begin
           expected_data = 32'h0; // Default for uninitialized memory
        end

        // Do the comparison
        if (s_trans.rdata !== expected_data) begin
          `uvm_error("SCB_MISMATCH", $sformatf("Data Mismatch at addr %0h. Expected: %0h, Actual: %0h", m_trans.addr, expected_data, s_trans.rdata))
          num_errors++;
        end else begin
          `uvm_info("SCB_MATCH", $sformatf("Read successful at addr %0h. Data: %0h", m_trans.addr, expected_data), UVM_LOW)
        end

        num_reads++;
      end
    end
  endtask

  virtual function void report_phase(uvm_phase phase);
    super.report_phase(phase);
    `uvm_info("SCB_REPORT", "-----------------------------------------", UVM_NONE)
    `uvm_info("SCB_REPORT", $sformatf("Total Writes: %0d", num_writes), UVM_NONE)
    `uvm_info("SCB_REPORT", $sformatf("Total Reads:  %0d", num_reads), UVM_NONE)
    if (num_errors == 0)
      `uvm_info("SCB_REPORT", "PASSED! No errors found.", UVM_NONE)
    else
      `uvm_error("SCB_REPORT", $sformatf("FAILED! %0d errors found.", num_errors))
    `uvm_info("SCB_REPORT", "-----------------------------------------", UVM_NONE)
  endfunction

endclass

`endif