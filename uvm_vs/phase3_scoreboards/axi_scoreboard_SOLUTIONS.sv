class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // ------------------------------------------------------------------------
  // TLM Analysis Exports (Receivers)
  // ------------------------------------------------------------------------
  // We use TLM FIFOs here to simplify handling asynchronous traffic
  uvm_tlm_analysis_fifo #(axi_seq_item) master_fifo;
  uvm_tlm_analysis_fifo #(axi_slave_seq_item) slave_fifo;

  // ------------------------------------------------------------------------
  // Reference Model Memory
  // ------------------------------------------------------------------------
  // Associative array mapping 32-bit address to 32-bit data
  bit [31:0] ref_memory [bit[31:0]];

  // Outstanding reads queue (to match responses to addresses)
  bit [31:0] pending_reads[$];

  // ------------------------------------------------------------------------
  // Constructor
  // ------------------------------------------------------------------------
  function new(string name = "axi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  // ------------------------------------------------------------------------
  // Build Phase
  // ------------------------------------------------------------------------
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // Instantiate the TLM FIFOs
    master_fifo = new("master_fifo", this);
    slave_fifo = new("slave_fifo", this);
  endfunction

  // ------------------------------------------------------------------------
  // Run Phase
  // ------------------------------------------------------------------------
  virtual task run_phase(uvm_phase phase);
    // Run comparison threads continuously
    fork
      process_master_traffic();
      process_slave_traffic();
    join
  endtask

  // ------------------------------------------------------------------------
  // Process Master Traffic (Update Reference Model)
  // ------------------------------------------------------------------------
  virtual task process_master_traffic();
    axi_seq_item master_item;
    forever begin
      // Get item from master monitor
      master_fifo.get(master_item);

      if (master_item.write_enable == 1) begin
        // It's a WRITE: update our reference model
        ref_memory[master_item.addr] = master_item.wdata;
        `uvm_info("SCB_WRITE", $sformatf("Stored WDATA='h%0h at ADDR='h%0h", master_item.wdata, master_item.addr), UVM_LOW)
      end else begin
        // It's a READ request: store the address in the pending queue
        // AXI reads decouple request and response, so we need to remember what address was asked for!
        pending_reads.push_back(master_item.addr);
        `uvm_info("SCB_READ_REQ", $sformatf("Pending read for ADDR='h%0h", master_item.addr), UVM_LOW)
      end
    end
  endtask

  // ------------------------------------------------------------------------
  // Process Slave Traffic (Compare Data)
  // ------------------------------------------------------------------------
  virtual task process_slave_traffic();
    axi_slave_seq_item slave_item;
    bit [31:0] expected_addr;
    bit [31:0] expected_data;

    forever begin
      // Get response item from slave monitor
      slave_fifo.get(slave_item);

      // In a real AXI protocol, we'd use ARID/RID to match requests to responses.
      // Here, we assume in-order completion for simplicity and pop the oldest pending read.
      if (pending_reads.size() > 0) begin
          expected_addr = pending_reads.pop_front();

          // Check if we have data written to this address
          if (ref_memory.exists(expected_addr)) begin
             expected_data = ref_memory[expected_addr];
          end else begin
             // Default state if never written
             expected_data = 32'h0;
             `uvm_warning("SCB_UNINIT", $sformatf("Reading uninitialized ADDR='h%0h. Expecting 0x0.", expected_addr))
          end

          // Compare!
          if (slave_item.rdata !== expected_data) begin
            `uvm_error("SCB_FAIL", $sformatf("Data mismatch at ADDR='h%0h! Expected: 'h%0h, Got: 'h%0h", expected_addr, expected_data, slave_item.rdata))
          end else begin
            `uvm_info("SCB_PASS", $sformatf("Data match at ADDR='h%0h! Data='h%0h", expected_addr, slave_item.rdata), UVM_LOW)
          end
      end else begin
          // We got a response from the slave but there were no pending reads?
          `uvm_error("SCB_EXTRA_RESP", "Received slave response but no read requests were pending!")
      end
    end
  endtask

endclass
