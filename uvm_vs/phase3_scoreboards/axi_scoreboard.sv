`ifndef AXI_SCOREBOARD_SV
`define AXI_SCOREBOARD_SV

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 5: Declare the analysis export to receive transactions from the monitor
  // This port will connect to the internal analysis FIFO.
  // uvm_analysis_export #(__TYPE__) __EXPORT_NAME__;


  // TODO 6: Declare a TLM analysis FIFO to buffer incoming transactions
  // uvm_tlm_analysis_fifo #(__TYPE__) __FIFO_NAME__;


  // Internal reference memory for predictor (Memory Map)
  bit [31:0] ref_mem [int];

  function new(string name = "axi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 7: Instantiate the analysis export and the analysis FIFO
    // __EXPORT_NAME__ = new("__EXPORT_NAME__", this);
    // __FIFO_NAME__ = new("__FIFO_NAME__", this);


  endfunction

  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    // Connect the export to the FIFO's analysis export
    // __EXPORT_NAME__.connect(__FIFO_NAME__.analysis_export);
  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item txn;

    `uvm_info(get_type_name(), "Starting Scoreboard Run Phase", UVM_LOW)

    forever begin
      // TODO 8: Get the next transaction from the FIFO, predict, and compare
      // 1. Wait and get transaction: __FIFO_NAME__.get(txn);
      // 2. If it's a write (txn.write_enable == 1):
      //    Update reference memory: ref_mem[txn.addr] = txn.wdata;
      //    `uvm_info(get_type_name(), $sformatf("Memory Updated: Addr=0x%0h, Data=0x%0h", txn.addr, txn.wdata), UVM_LOW)
      // 3. If it's a read (txn.write_enable == 0):
      //    Check if address exists in memory. If not, expected data is 0.
      //    Compare expected data vs actual data (txn.rdata).
      //    Report Match or Mismatch using `uvm_info or `uvm_error.



    end
  endtask

endclass

`endif
