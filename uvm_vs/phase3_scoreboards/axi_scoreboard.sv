class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 1: Declare Analysis Exports and FIFOs
  // Hint: You need an export and a fifo to receive transactions from the monitor.
  // Declare uvm_analysis_export #(axi_seq_item) and uvm_tlm_analysis_fifo #(axi_seq_item)




  // TODO 3: Declare the internal memory model
  // Hint: Use an associative array indexed by a 32-bit logic and holding 32-bit logic data.



  function new(string name = "axi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 2: Instantiate the FIFO in the build_phase
    // Hint: fifo = new("fifo_name", this);


  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item txn;
    logic [31:0] expected_data;

    forever begin
      // Get the next transaction from the FIFO
      item_collected_fifo.get(txn);

      // TODO 4: Implement the comparison logic
      // Check if the transaction is a WRITE (write_enable == 1) or READ (write_enable == 0)

      if (txn.write_enable) begin
        // It's a WRITE: Update the internal associative memory

        `uvm_info("SCB_WRITE", $sformatf("Stored Write: Addr=0x%0h, Data=0x%0h", txn.addr, txn.wdata), UVM_LOW)

      end else begin
        // It's a READ: Look up expected data and compare

        // 4a: Check if address exists in memory using .exists()
        // If it doesn't exist, assume a default of 0.



        // 4b: Compare txn.rdata against expected_data
        // Use `uvm_error for mismatch and `uvm_info for match


      end
    end
  endtask

endclass