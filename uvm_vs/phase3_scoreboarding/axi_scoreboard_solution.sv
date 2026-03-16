`uvm_analysis_imp_decl(_master)
`uvm_analysis_imp_decl(_slave)

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // Declare the analysis exports for master and slave
  uvm_analysis_imp_master#(axi_seq_item, axi_scoreboard) master_export;
  uvm_analysis_imp_slave#(axi_seq_item, axi_scoreboard) slave_export;

  // Declare an associative array to store expected data by address
  logic [31:0] expected_mem [logic[31:0]];

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // Construct the analysis exports using new()
    master_export = new("master_export", this);
    slave_export  = new("slave_export", this);
  endfunction

  // Function called when the master monitor sends a transaction
  virtual function void write_master(axi_seq_item item);
    // If it's a write operation, store the wdata in expected_mem using the addr as the key
    if (item.write_enable) begin
      expected_mem[item.addr] = item.wdata;
      `uvm_info("SCOREBOARD", $sformatf("Stored WRITE data 0x%0h at addr 0x%0h", item.wdata, item.addr), UVM_HIGH)
    end
  endfunction

  // Function called when the slave monitor sends a transaction
  virtual function void write_slave(axi_seq_item item);
    // If it's a read operation, check if the addr exists in expected_mem
    if (!item.write_enable) begin
      if (expected_mem.exists(item.addr)) begin
        // If it exists, compare expected_mem[addr] with item.rdata
        if (expected_mem[item.addr] == item.rdata) begin
          `uvm_info("SCOREBOARD", $sformatf("MATCH: Read data 0x%0h from addr 0x%0h", item.rdata, item.addr), UVM_LOW)
        end else begin
          `uvm_error("SCOREBOARD", $sformatf("MISMATCH at addr 0x%0h: Expected 0x%0h, Actual 0x%0h", item.addr, expected_mem[item.addr], item.rdata))
        end
      end else begin
        `uvm_warning("SCOREBOARD", $sformatf("Read from uninitialized address 0x%0h", item.addr))
      end
    end
  endfunction

endclass
