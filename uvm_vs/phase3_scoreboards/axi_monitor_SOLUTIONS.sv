class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)
  uvm_analysis_port#(axi_seq_item) ap;
  virtual axi_if vif;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    ap = new("ap", this);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif))
      `uvm_fatal("NOVIF", "No virtual interface found")
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item item;
    forever begin
      @(posedge vif.clk);
      if (vif.valid && vif.ready) begin
        item = axi_seq_item::type_id::create("item");
        item.addr = vif.addr;
        item.data = vif.data;
        ap.write(item);
      end
    end
  endtask
endclass
