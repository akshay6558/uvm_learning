`ifndef AXI_MONITOR_SOLUTION_SV
`define AXI_MONITOR_SOLUTION_SV

class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // Virtual interface handle
  virtual axi_if vif;

  // TODO 1: Declare a uvm_analysis_port named 'item_collected_port'
  // that broadcasts transactions of type 'axi_seq_item'
  // -------------------------------------------------------------------------
  uvm_analysis_port #(axi_seq_item) item_collected_port;
  // -------------------------------------------------------------------------

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NO_VIF", {"virtual interface must be set for: ", get_full_name(), ".vif"});
    end

    // TODO 2: Instantiate the analysis port 'item_collected_port'
    // -------------------------------------------------------------------------
    item_collected_port = new("item_collected_port", this);
    // -------------------------------------------------------------------------
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item tr;

    forever begin
      tr = axi_seq_item::type_id::create("tr");

      // Wait for valid handshake on interface
      @(posedge vif.clk);
      while (!(vif.valid && vif.ready)) begin
        @(posedge vif.clk);
      end

      // Sample data from interface
      tr.addr = vif.addr;
      tr.wdata = vif.wdata;
      tr.write_enable = vif.write_enable;

      `uvm_info(get_type_name(), $sformatf("Monitor sampled: Addr=%0h, Data=%0h, Write=%0b",
                                           tr.addr, tr.wdata, tr.write_enable), UVM_HIGH)

      // TODO 3: Broadcast the sampled transaction 'tr' using the analysis port
      // -------------------------------------------------------------------------
      item_collected_port.write(tr);
      // -------------------------------------------------------------------------
    end
  endtask
endclass

`endif
