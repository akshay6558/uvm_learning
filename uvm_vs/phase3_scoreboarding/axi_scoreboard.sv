`ifndef AXI_SCOREBOARD_SV
`define AXI_SCOREBOARD_SV

// AXI Scoreboard for verifying Write and Read data integrity
class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // FIFOs to receive transactions from monitors
  // TODO 1: Declare two uvm_tlm_analysis_fifo parameterized with axi_seq_item
  // Name them: m_req_fifo (for master) and m_rsp_fifo (for slave)


  // Reference Model
  // TODO 2: Declare an associative array to act as memory
  // It should store 32-bit data, keyed by a 32-bit address
  // Name it: expected_memory


  // Constructor
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  // Build Phase
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 3: Instantiate the two FIFOs created in TODO 1


  endfunction

  // Run Phase
  virtual task run_phase(uvm_phase phase);
    axi_seq_item req_item;
    axi_seq_item rsp_item;

    forever begin
      // TODO 4: Get a transaction from the master monitor FIFO (m_req_fifo)
      // Store it in req_item


      if (req_item.write_enable) begin
        // It's a WRITE transaction
        // TODO 5: Update the expected_memory with the write data (req_item.wdata)
        // at the requested address (req_item.addr)

        `uvm_info("SCB", $sformatf("Stored Write: Addr=%0h, Data=%0h", req_item.addr, req_item.wdata), UVM_MEDIUM)

      end else begin
        // It's a READ transaction
        // TODO 6: We need to check if the slave returned the correct data.
        // Get the corresponding response transaction from m_rsp_fifo
        // Store it in rsp_item


        // TODO 7: Compare the expected data with the actual data
        // 1. Check if the address exists in expected_memory
        // 2. If it does, compare expected_memory[req_item.addr] with rsp_item.rdata
        // 3. If they don't match, throw a `uvm_error with a descriptive message
        // 4. (Optional) If it doesn't exist, maybe print a warning about reading uninitialized memory







      end
    end
  endtask

endclass

`endif
