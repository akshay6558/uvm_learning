//==============================================================================
// File: axi_scoreboard_SOLUTIONS.sv
// Description: AXI Scoreboard - Solutions for Phase 3
//==============================================================================

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 2.1 SOLUTION: Declare Analysis Export
  uvm_analysis_imp#(axi_seq_item, axi_scoreboard) item_collected_export;

  int expected_memory[int]; // Address -> Data

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 2.2 SOLUTION: Instantiate Export
    item_collected_export = new("item_collected_export", this);
  endfunction

  // TODO 2.3 SOLUTION: Implement write() method
  virtual function void write(axi_seq_item item);

    if (item.write_enable) begin
      // Predictor: Store expected behavior
      expected_memory[item.addr] = item.wdata;
      `uvm_info(get_type_name(), $sformatf("SCB PREDICT: Saved Addr=%0h, Data=%0h to Memory Model", item.addr, item.wdata), UVM_HIGH)
    end else begin
      // Comparator: Check actual behavior against prediction
      if (expected_memory.exists(item.addr)) begin
        if (item.rdata != expected_memory[item.addr]) begin
          `uvm_error("SCB_FAIL", $sformatf("Mismatch at Addr %0h! Expected: %0h, Got: %0h", item.addr, expected_memory[item.addr], item.rdata))
        end else begin
          `uvm_info("SCB_PASS", $sformatf("Match at Addr %0h! Data=%0h", item.addr, item.rdata), UVM_LOW)
        end
      end else begin
        `uvm_warning("SCB_WARN", $sformatf("Read from uninitialized Addr %0h! Cannot verify rdata %0h", item.addr, item.rdata))
      end
    end

  endfunction

endclass
