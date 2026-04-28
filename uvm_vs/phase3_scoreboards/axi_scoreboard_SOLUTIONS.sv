`ifndef AXI_SCOREBOARD_SOLUTIONS_SV
`define AXI_SCOREBOARD_SOLUTIONS_SV

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // SOLUTION 5: Declare the analysis export
  uvm_analysis_export #(axi_seq_item) item_collected_export;

  // SOLUTION 6: Declare a TLM analysis FIFO
  uvm_tlm_analysis_fifo #(axi_seq_item) item_collected_fifo;

  // Internal reference memory for predictor (Memory Map)
  bit [31:0] ref_mem [int];

  function new(string name = "axi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // SOLUTION 7: Instantiate the analysis export and the analysis FIFO
    item_collected_export = new("item_collected_export", this);
    item_collected_fifo = new("item_collected_fifo", this);

  endfunction

  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    // Connect the export to the FIFO's analysis export
    item_collected_export.connect(item_collected_fifo.analysis_export);
  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item txn;
    bit [31:0] expected_data;

    `uvm_info(get_type_name(), "Starting Scoreboard Run Phase", UVM_LOW)

    forever begin
      // SOLUTION 8: Get the next transaction, predict, and compare
      item_collected_fifo.get(txn);

      if (txn.write_enable == 1) begin
        // Predictor: Update internal memory model
        ref_mem[txn.addr] = txn.wdata;
        `uvm_info(get_type_name(), $sformatf("Memory Updated: Addr=0x%0h, Data=0x%0h", txn.addr, txn.wdata), UVM_LOW)
      end
      else begin
        // Predictor: Calculate expected read data
        if (ref_mem.exists(txn.addr)) begin
          expected_data = ref_mem[txn.addr];
        end else begin
          expected_data = 32'h0; // Default read value for uninitialized memory
        end

        // Comparator: Compare expected vs actual
        if (expected_data === txn.rdata) begin
          `uvm_info(get_type_name(), $sformatf("PASS! Addr: 0x%0h | Expected: 0x%0h | Actual: 0x%0h",
                                                txn.addr, expected_data, txn.rdata), UVM_LOW)
        end else begin
          `uvm_error(get_type_name(), $sformatf("FAIL! Addr: 0x%0h | Expected: 0x%0h | Actual: 0x%0h",
                                                txn.addr, expected_data, txn.rdata))
        end
      end
    end
  endtask

endclass

`endif
