class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  virtual axi_if vif;

  uvm_analysis_port #(axi_seq_item) item_collected_port;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    item_collected_port = new("item_collected_port", this);

    if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NO_VIF", {"virtual interface must be set for: ", get_full_name(), ".vif"});
    end
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item captured_item;

    forever begin
      // Wait for a valid handshake (simplified AXI monitor logic)
      @(posedge vif.clk);

      if (vif.valid && vif.ready) begin
        captured_item = axi_seq_item::type_id::create("captured_item");

        captured_item.addr = vif.addr;
        captured_item.wdata = vif.wdata;
        captured_item.write_enable = vif.write_enable;

        // Wait for response (simplified)
        @(posedge vif.clk);
        captured_item.bresp = vif.bresp;
        captured_item.rdata = vif.rdata;

        `uvm_info(get_type_name(), $sformatf("Captured transaction: %s", captured_item.sprint()), UVM_HIGH)
        item_collected_port.write(captured_item);
      end
    end
  endtask

endclass
