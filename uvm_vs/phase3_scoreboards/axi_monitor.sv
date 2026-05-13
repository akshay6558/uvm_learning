class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)
  uvm_analysis_port#(axi_seq_item) ap;
  virtual axi_if vif;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    ap = new("ap", this);
  endfunction

  // TODO 1: Implement build_phase and get vif from config_db
  // TODO 2: Implement run_phase to sample signals and write to ap
endclass
