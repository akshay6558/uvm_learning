class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // Analysis exports to receive transactions from monitors
  uvm_analysis_export #(axi_seq_item) master_export;
  uvm_analysis_export #(axi_seq_item) slave_export;

  // TLM Analysis FIFOs to store incoming transactions
  // TODO 1: Declare two uvm_tlm_analysis_fifo objects parameterized with axi_seq_item
  // Name them 'master_fifo' and 'slave_fifo'

  // Reference model / Memory
  logic [31:0] ref_mem [int];

  function new(string name = "axi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // Instantiate exports
    master_export = new("master_export", this);
    slave_export = new("slave_export", this);

    // TODO 2: Instantiate the two analysis FIFOs
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    // TODO 3: Connect the exports to the FIFOs' export ports
    // Hint: master_export.connect(master_fifo.analysis_export);
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item master_item, slave_item;

    forever begin
      // TODO 4: Get items from both FIFOs using the 'get' method
      // Hint: master_fifo.get(master_item);

      // Simple memory model check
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
