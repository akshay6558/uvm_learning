class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)
  uvm_analysis_imp#(axi_seq_item, axi_scoreboard) ap_imp;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    ap_imp = new("ap_imp", this);
  endfunction

  virtual function void write(axi_seq_item item);
    `uvm_info("SCB", $sformatf("Received item: addr=%0h data=%0h", item.addr, item.data), UVM_LOW)
    // Add comparison logic here
  endfunction
endclass
