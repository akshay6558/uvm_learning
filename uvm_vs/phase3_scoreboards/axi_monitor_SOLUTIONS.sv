//==============================================================================
// File: axi_monitor_SOLUTIONS.sv
// Description: Solution for AXI Monitor
//==============================================================================

class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  virtual axi_if vif;

  // TODO 1 SOLUTION: Declare the TLM Analysis Port
  uvm_analysis_port#(axi_seq_item) item_collected_port;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 2 SOLUTION: Create the Analysis Port
    item_collected_port = new("item_collected_port", this);

    if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif))
      `uvm_fatal("NOVIF", "Virtual interface not found!")
  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item trans;
    wait(vif.rst_n == 1);
    forever begin
      trans = axi_seq_item::type_id::create("trans");

      @(posedge vif.clk iff (vif.awvalid && vif.awready));
      trans.addr = vif.awaddr;
      trans.write_enable = 1;

      @(posedge vif.clk iff (vif.wvalid && vif.wready));
      trans.data = vif.wdata;

      @(posedge vif.clk iff (vif.bvalid && vif.bready));
      trans.bresp = vif.bresp;

      `uvm_info(get_type_name(), $sformatf("Monitored Write Transaction: Addr=0x%0h, Data=0x%0h, Resp=%0d", trans.addr, trans.data, trans.bresp), UVM_HIGH)

      // TODO 3 SOLUTION: Broadcast the transaction
      item_collected_port.write(trans);
    end
  endtask
endclass
