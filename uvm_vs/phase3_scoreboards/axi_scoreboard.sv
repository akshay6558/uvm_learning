// AXI Scoreboard Template
// TODO 4: Declare the analysis export/imp for receiving transactions from the monitor
// TODO 5: Create the write() function to handle incoming transactions
// TODO 6: Implement logic to check expected vs actual data

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 4: Declare an analysis imp parameterized with axi_seq_item and this scoreboard class
  // uvm_analysis_imp #(axi_seq_item, axi_scoreboard) item_collected_export;

  // Associative array to act as simulated memory (golden model)
  bit [31:0] expected_mem [bit[31:0]];

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // Instantiate the analysis imp
    // item_collected_export = new("item_collected_export", this);
  endfunction

  // TODO 5: Create the write function required by uvm_analysis_imp
  // virtual function void write(axi_seq_item tr);
  //   `uvm_info(get_type_name(), $sformatf("Scoreboard received: %s", tr.sprint()), UVM_HIGH)
  //
  //   // TODO 6: Implement checking logic
  //   // If tr.write_enable is true:
  //   //    Update expected_mem[tr.addr] with tr.wdata
  //   // If tr.write_enable is false (it's a read):
  //   //    Check if expected_mem[tr.addr] matches tr.rdata
  //   //    Use `uvm_error if they don't match!
  // endfunction

endclass
