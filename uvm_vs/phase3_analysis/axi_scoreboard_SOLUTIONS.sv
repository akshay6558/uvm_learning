// We need this macro to define a custom suffix for the write function
`uvm_analysis_imp_decl(_monitor_data)

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 5: Declare the analysis imp port parameterized with axi_seq_item and axi_scoreboard
  // Name it 'mon_export' and use the _monitor_data suffix type
  uvm_analysis_imp_monitor_data #(axi_seq_item, axi_scoreboard) mon_export;

  // A simple associative array to act as our memory/golden model
  bit [31:0] mem [int];

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // Instantiate the export
    mon_export = new("mon_export", this);
  endfunction

  // TODO 6: Implement the write function
  // The function name must be 'write_monitor_data' to match the imp declaration
  virtual function void write_monitor_data(axi_seq_item tx);

    // TODO 7: Update the golden model for writes
    // If tx is a write (tx.write_enable == 1), store tx.data into mem[tx.addr]
    if (tx.write_enable == 1) begin
      mem[tx.addr] = tx.data;
      `uvm_info("SCB", $sformatf("Stored Write: Addr=%0h, Data=%0h", tx.addr, tx.data), UVM_HIGH)
    end

    // TODO 8: Check the data for reads
    // If tx is a read (tx.write_enable == 0):
    else begin
      if (mem.exists(tx.addr)) begin
        if (tx.data != mem[tx.addr]) begin
          `uvm_error("SCB_FAIL", $sformatf("Data mismatch at Addr=%0h. Expected=%0h, Actual=%0h",
                                           tx.addr, mem[tx.addr], tx.data))
        end else begin
           `uvm_info("SCB_PASS", $sformatf("Data match at Addr=%0h. Data=%0h", tx.addr, tx.data), UVM_HIGH)
        end
      end else begin
        `uvm_warning("SCB_UNINIT", $sformatf("Read from uninitialized memory at Addr=%0h. Actual=%0h", tx.addr, tx.data))
      end
    end

  endfunction

endclass
