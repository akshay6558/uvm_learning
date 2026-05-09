//==============================================================================
// MODULE: AXI Scoreboard (Solution)
//==============================================================================

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  //----------------------------------------------------------------------------
  // TLM Analysis FIFO
  //----------------------------------------------------------------------------
  uvm_tlm_analysis_fifo #(axi_seq_item) item_collected_export;

  // Reference memory model (associative array)
  bit [31:0] ref_mem [int];

  // Variables for tracking statistics
  int matched = 0;
  int mismatched = 0;

  //----------------------------------------------------------------------------
  // Constructor
  //----------------------------------------------------------------------------
  function new(string name = "axi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  //----------------------------------------------------------------------------
  // Build Phase
  //----------------------------------------------------------------------------
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    item_collected_export = new("item_collected_export", this);
  endfunction

  //----------------------------------------------------------------------------
  // Run Phase
  //----------------------------------------------------------------------------
  virtual task run_phase(uvm_phase phase);
    axi_seq_item item;

    forever begin
      // Retrieve transaction from FIFO
      item_collected_export.get(item);

      if (item.write_enable) begin
        // Update Reference Model on Write
        ref_mem[item.addr] = item.wdata;
        `uvm_info(get_type_name(), $sformatf("Memory Updated: Addr=0x%0h, Data=0x%0h", item.addr, item.wdata), UVM_HIGH)
      end else begin
        // Check Data on Read
        if (ref_mem.exists(item.addr)) begin
          if (item.rdata == ref_mem[item.addr]) begin
            `uvm_info(get_type_name(), $sformatf("PASS: Addr=0x%0h, Expected=0x%0h, Actual=0x%0h", item.addr, ref_mem[item.addr], item.rdata), UVM_LOW)
            matched++;
          end else begin
            `uvm_error(get_type_name(), $sformatf("FAIL: Addr=0x%0h, Expected=0x%0h, Actual=0x%0h", item.addr, ref_mem[item.addr], item.rdata))
            mismatched++;
          end
        end else begin
           `uvm_warning(get_type_name(), $sformatf("Read from uninitialized address: 0x%0h", item.addr))
        end
      end
    end
  endtask

  //----------------------------------------------------------------------------
  // Report Phase
  //----------------------------------------------------------------------------
  virtual function void report_phase(uvm_phase phase);
    `uvm_info(get_type_name(), $sformatf("Scoreboard Summary: %0d Matches, %0d Mismatches", matched, mismatched), UVM_NONE)
  endfunction

endclass
