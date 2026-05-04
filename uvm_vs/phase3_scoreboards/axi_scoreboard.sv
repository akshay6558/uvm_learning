class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 5: Declare a uvm_analysis_imp port to receive transactions
  // Hint: uvm_analysis_imp #(axi_seq_item, axi_scoreboard) item_export;

  // Associative array to act as simulated memory
  logic [31:0] memory [logic [31:0]];

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 6: Create the analysis imp port
    // Hint: item_export = new("item_export", this);
  endfunction

  // TODO 7: Implement the write() function which is called by the analysis port
  // Hint: function void write(axi_seq_item item);

    // TODO 8: Implement the comparison logic inside the write function
    // If it's a write operation (item.write_enable == 1), store item.data in memory[item.addr]
    // If it's a read operation (item.write_enable == 0), compare item.data with memory[item.addr]
    // Issue a `uvm_error` if there's a mismatch, otherwise a `uvm_info` for match.
    // Remember to check if memory.exists(item.addr) before reading.

endclass