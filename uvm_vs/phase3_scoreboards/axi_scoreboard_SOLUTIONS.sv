`uvm_analysis_imp_decl(_master)
`uvm_analysis_imp_decl(_slave)

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // ------------------------------------------------------------------------
  // TODO 1: Declare the Analysis Implementation Ports (Exports)
  // ------------------------------------------------------------------------
  uvm_analysis_imp_master#(axi_seq_item, axi_scoreboard) item_collected_export_master;
  uvm_analysis_imp_slave#(axi_seq_item, axi_scoreboard)  item_collected_export_slave;

  // Storage for predicting responses (Memory Map)
  int memory_map[int];

  // ------------------------------------------------------------------------
  // TODO 2: Build Phase
  // ------------------------------------------------------------------------
  function new(string name = "axi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // Instantiate the two analysis exports created in TODO 1
    item_collected_export_master = new("item_collected_export_master", this);
    item_collected_export_slave  = new("item_collected_export_slave", this);
  endfunction

  // ------------------------------------------------------------------------
  // TODO 3: Implement write_master()
  // ------------------------------------------------------------------------
  virtual function void write_master(axi_seq_item item);
    `uvm_info(get_type_name(), $sformatf("Received Transaction from Master: Addr=0x%0h, Write=%0b, Data=0x%0h",
                                          item.addr, item.write_enable, item.wdata), UVM_HIGH)

    if (item.write_enable) begin
      // Predictor: Update memory model on write
      memory_map[item.addr] = item.wdata;
      `uvm_info(get_type_name(), $sformatf("Predictor: Updated Memory Model Addr=0x%0h, Data=0x%0h", item.addr, item.wdata), UVM_MEDIUM)
    end
  endfunction

  // ------------------------------------------------------------------------
  // TODO 4: Implement write_slave()
  // ------------------------------------------------------------------------
  virtual function void write_slave(axi_seq_item item);
    `uvm_info(get_type_name(), $sformatf("Received Transaction from Slave: Addr=0x%0h, Write=%0b, RData=0x%0h",
                                          item.addr, item.write_enable, item.rdata), UVM_HIGH)

    // Checker: Verify read data matches predicted memory model
    if (!item.write_enable) begin
      if (memory_map.exists(item.addr)) begin
        if (memory_map[item.addr] == item.rdata) begin
          `uvm_info(get_type_name(), $sformatf("PASS: Read Data Match at Addr=0x%0h (Expected=0x%0h, Actual=0x%0h)",
                                                item.addr, memory_map[item.addr], item.rdata), UVM_LOW)
        end else begin
          `uvm_error(get_type_name(), $sformatf("FAIL: Read Data Mismatch at Addr=0x%0h (Expected=0x%0h, Actual=0x%0h)",
                                                 item.addr, memory_map[item.addr], item.rdata))
        end
      end else begin
        `uvm_info(get_type_name(), $sformatf("WARNING: Read from uninitialized Addr=0x%0h. Actual RData=0x%0h", item.addr, item.rdata), UVM_LOW)
      end
    end
  endfunction

endclass
