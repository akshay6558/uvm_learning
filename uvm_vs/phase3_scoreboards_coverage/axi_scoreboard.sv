`ifndef AXI_SCOREBOARD_SV
`define AXI_SCOREBOARD_SV

// AXI Scoreboard for verifying Write and Read data integrity
class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // --------------------------------------------------------
  // TODO 1: Declare Analysis Exports
  // --------------------------------------------------------
  // Declare two uvm_tlm_analysis_fifo objects parameterized with axi_seq_item.
  // One for master transactions (m_master_fifo) and one for slave responses (m_slave_fifo)
  //
  // ...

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
    // TODO 2: Instantiate Analysis FIFOs
    // --------------------------------------------------------
    // Instantiate m_master_fifo and m_slave_fifo
    // ...
  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item m_trans;
    axi_slave_seq_item s_trans;

    // We use a forever loop to continuously check for new transactions
    forever begin
      // --------------------------------------------------------
      // TODO 3: Get Master Transaction
      // --------------------------------------------------------
      // Get the next transaction from m_master_fifo and store it in m_trans
      // Use the .get() method on the fifo
      // ...

      // Process the transaction
      if (m_trans.write_enable) begin
        // --------------------------------------------------------
        // TODO 4: Update Memory Model on Writes
        // --------------------------------------------------------
        // Update the memory_model at the address specified by m_trans.addr
        // with the data specified by m_trans.wdata
        // ...

        `uvm_info("SCB_WRITE", $sformatf("Stored %0h at address %0h", m_trans.wdata, m_trans.addr), UVM_LOW)
        num_writes++;
      end
      else begin
        // It's a Read transaction. We need to wait for the Slave's response to check the data.

        // --------------------------------------------------------
        // TODO 5: Get Slave Response
        // --------------------------------------------------------
        // Get the corresponding response from m_slave_fifo and store it in s_trans
        // ...

        // --------------------------------------------------------
        // TODO 6: Compare Read Data
        // --------------------------------------------------------
        // Compare the read data (s_trans.rdata) with the expected data from memory_model
        // Note: Check if the address exists in memory_model first, if not, assume expected is 0
        // ...

        bit [31:0] expected_data;
        if (memory_model.exists(m_trans.addr)) begin
           expected_data = memory_model[m_trans.addr];
        end else begin
           expected_data = 32'h0; // Default for uninitialized memory
        end

        // Do the comparison here...
        // if (...) begin
        //   `uvm_error(...)
        //   num_errors++;
        // end else begin
        //   `uvm_info(...)
        // end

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
