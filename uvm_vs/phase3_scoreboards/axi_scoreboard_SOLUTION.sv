`include "uvm_macros.svh"
import uvm_pkg::*;

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // SOLUTION 2.1: Declare a uvm_analysis_imp parameterized with your transaction item and this component.
  uvm_analysis_imp #(axi_seq_item, axi_scoreboard) item_collected_export;

  // A memory map to store the expected data
  // Using an associative array for sparse memory representation
  bit [31:0] mem_map [bit [31:0]];

  function new(string name = "axi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // SOLUTION 2.2: Instantiate the uvm_analysis_imp export you declared above.
    item_collected_export = new("item_collected_export", this);
  endfunction

  // SOLUTION 2.3: Implement the 'write' function that the analysis_imp expects.
  virtual function void write(axi_seq_item item);
    // Write transaction handling
    if (item.write_enable) begin
      mem_map[item.addr] = item.wdata;
      `uvm_info("SCB", $sformatf("Stored data 0x%0h at address 0x%0h", item.wdata, item.addr), UVM_MEDIUM)
    end
    // Read transaction handling
    else begin
      if (mem_map.exists(item.addr)) begin
        if (mem_map[item.addr] == item.rdata) begin
          `uvm_info("SCB", $sformatf("Match! Address 0x%0h expected data 0x%0h, received 0x%0h",
                                     item.addr, mem_map[item.addr], item.rdata), UVM_MEDIUM)
        end else begin
          `uvm_error("SCB_FAIL", $sformatf("Mismatch! Address 0x%0h expected data 0x%0h, but received 0x%0h",
                                           item.addr, mem_map[item.addr], item.rdata))
        end
      end else begin
        `uvm_warning("SCB_WARN", $sformatf("Read from uninitialized address 0x%0h, received data 0x%0h",
                                           item.addr, item.rdata))
      end
    end
  endfunction

endclass
