class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  uvm_analysis_imp #(axi_seq_item, axi_scoreboard) item_collected_export;

  bit [31:0] expected_mem [bit[31:0]];

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    item_collected_export = new("item_collected_export", this);
  endfunction

  virtual function void write(axi_seq_item tr);
    `uvm_info(get_type_name(), $sformatf("Scoreboard received transaction at addr 0x%0h", tr.addr), UVM_HIGH)

    if (tr.write_enable) begin
      // It's a write transaction, update our golden model memory
      expected_mem[tr.addr] = tr.wdata;
      `uvm_info(get_type_name(), $sformatf("Stored data 0x%0h at addr 0x%0h", tr.wdata, tr.addr), UVM_HIGH)
    end else begin
      // It's a read transaction, check against golden model
      if (expected_mem.exists(tr.addr)) begin
        if (expected_mem[tr.addr] == tr.rdata) begin
           `uvm_info(get_type_name(), $sformatf("PASS: Read data 0x%0h at addr 0x%0h matches expected", tr.rdata, tr.addr), UVM_MEDIUM)
        end else begin
           `uvm_error(get_type_name(), $sformatf("FAIL: Read data mismatch at addr 0x%0h! Expected: 0x%0h, Actual: 0x%0h",
                                                 tr.addr, expected_mem[tr.addr], tr.rdata))
        end
      end else begin
        `uvm_warning(get_type_name(), $sformatf("Read from uninitialized address 0x%0h. Actual data: 0x%0h", tr.addr, tr.rdata))
      end
    end
  endfunction

endclass
