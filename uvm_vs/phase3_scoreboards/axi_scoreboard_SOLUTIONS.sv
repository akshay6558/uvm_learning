class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 1: Declare Analysis Exports and FIFOs
  // Hint: You need an export and a fifo to receive transactions from the monitor.
  // Declare uvm_analysis_export #(axi_seq_item) and uvm_tlm_analysis_fifo #(axi_seq_item)
  uvm_analysis_export #(axi_seq_item) item_collected_export;
  uvm_tlm_analysis_fifo #(axi_seq_item) item_collected_fifo;


  // TODO 3: Declare the internal memory model
  // Hint: Use an associative array indexed by a 32-bit logic and holding 32-bit logic data.
  logic [31:0] ref_memory [logic [31:0]];


  function new(string name = "axi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 2: Instantiate the FIFO in the build_phase
    // Hint: fifo = new("fifo_name", this);
    item_collected_export = new("item_collected_export", this);
    item_collected_fifo = new("item_collected_fifo", this);

  endfunction

  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    item_collected_export.connect(item_collected_fifo.analysis_export);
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
        ref_memory[txn.addr] = txn.wdata;
        `uvm_info("SCB_WRITE", $sformatf("Stored Write: Addr=0x%0h, Data=0x%0h", txn.addr, txn.wdata), UVM_LOW)

      end else begin
        // It's a READ: Look up expected data and compare

        // 4a: Check if address exists in memory using .exists()
        // If it doesn't exist, assume a default of 0.
        if (ref_memory.exists(txn.addr)) begin
          expected_data = ref_memory[txn.addr];
        end else begin
          expected_data = 32'h00000000;
        end


        // 4b: Compare txn.rdata against expected_data
        // Use `uvm_error for mismatch and `uvm_info for match
        if (txn.rdata != expected_data) begin
          `uvm_error("SCB_FAIL", $sformatf("Read Data Mismatch at Addr 0x%0h! Expected: 0x%0h, Actual: 0x%0h", txn.addr, expected_data, txn.rdata))
        end else begin
          `uvm_info("SCB_PASS", $sformatf("Read Data Match at Addr 0x%0h! Value: 0x%0h", txn.addr, txn.rdata), UVM_LOW)
        end

      end
    end
  endtask

endclass