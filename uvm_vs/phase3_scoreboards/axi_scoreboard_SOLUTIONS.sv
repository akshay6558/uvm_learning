class axi_scoreboard_SOLUTIONS extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard_SOLUTIONS)

  // Analysis exports to receive transactions from monitors
  uvm_analysis_export #(axi_seq_item) master_export;
  uvm_analysis_export #(axi_seq_item) slave_export;

  // TLM Analysis FIFOs to store incoming transactions
  uvm_tlm_analysis_fifo #(axi_seq_item) master_fifo;
  uvm_tlm_analysis_fifo #(axi_seq_item) slave_fifo;

  // Reference model / Memory
  logic [31:0] ref_mem [int];

  function new(string name = "axi_scoreboard_SOLUTIONS", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // Instantiate exports
    master_export = new("master_export", this);
    slave_export = new("slave_export", this);

    // Instantiate FIFOs
    master_fifo = new("master_fifo", this);
    slave_fifo = new("slave_fifo", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    // Connect exports to FIFOs
    master_export.connect(master_fifo.analysis_export);
    slave_export.connect(slave_fifo.analysis_export);
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item master_item, slave_item;

    forever begin
      // Get items from FIFOs
      master_fifo.get(master_item);
      slave_fifo.get(slave_item);

      // Verify that the transactions match between master and slave monitors
      if (master_item.addr != slave_item.addr) begin
         `uvm_error("SCB_MISMATCH", "Address mismatch between master and slave monitors!")
      end

      // Simple memory model check (using master_item as truth)
      if (master_item.write_enable) begin
        // Update reference memory on a write
        ref_mem[master_item.addr] = master_item.wdata;
        `uvm_info("SCB", $sformatf("Stored data 0x%0h at addr 0x%0h", master_item.wdata, master_item.addr), UVM_LOW)
      end else begin
        // Compare on a read
        if (ref_mem.exists(master_item.addr)) begin
          if (master_item.rdata == ref_mem[master_item.addr]) begin
             `uvm_info("SCB_PASS", $sformatf("Read match: Addr=0x%0h, Data=0x%0h", master_item.addr, master_item.rdata), UVM_LOW)
          end else begin
             `uvm_error("SCB_FAIL", $sformatf("Read mismatch: Addr=0x%0h. Expected=0x%0h, Actual=0x%0h",
                                              master_item.addr, ref_mem[master_item.addr], master_item.rdata))
          end
        end else begin
           `uvm_warning("SCB_WARN", $sformatf("Read from uninitialized address: 0x%0h", master_item.addr))
        end
      end
    end
  endtask

endclass
