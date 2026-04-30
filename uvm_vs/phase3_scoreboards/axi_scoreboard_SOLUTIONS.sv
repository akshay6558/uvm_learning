class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // SOLUTION 1: Declare an analysis implementation port
  uvm_analysis_imp #(axi_seq_item, axi_scoreboard) item_export;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // SOLUTION 2: Create the analysis implementation port
    item_export = new("item_export", this);
  endfunction

  // SOLUTION 3: Implement the write method for the analysis port
  virtual function void write(axi_seq_item t);
    `uvm_info(get_type_name(), $sformatf("Scoreboard received transaction: Addr=0x%0h, Data=0x%0h", t.addr, t.wdata), UVM_LOW)
    // Add comparison logic here
  endfunction

endclass
