class axi_monitor_SOLUTIONS extends uvm_monitor;
  `uvm_component_utils(axi_monitor_SOLUTIONS)

  // Virtual interface to observe signals
  virtual axi_if vif;

  // Analysis port to broadcast observed transactions
  uvm_analysis_port #(axi_seq_item) ap;

  function new(string name = "axi_monitor_SOLUTIONS", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // Get virtual interface from config_db
    if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NOVIF", "Virtual interface must be set for: ", get_full_name(), ".vif");
    end

    // Instantiate the analysis port
    ap = new("ap", this);
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item item;

    forever begin
      item = axi_seq_item::type_id::create("item");

      // Wait for reset to be de-asserted
      wait(vif.reset_n == 1'b1);

      @(posedge vif.clk);

      // Sample Write Transaction
      if (vif.awvalid && vif.awready && vif.wvalid && vif.wready) begin
        item.write_enable = 1'b1;
        item.addr = vif.awaddr;
        item.wdata = vif.wdata;
        // Broadcast the item
        ap.write(item);
        `uvm_info("MON", $sformatf("Observed WRITE: Addr=0x%0h, Data=0x%0h", item.addr, item.wdata), UVM_HIGH)
      end
      // Sample Read Transaction
      else if (vif.arvalid && vif.arready && vif.rvalid && vif.rready) begin
        item.write_enable = 1'b0;
        item.addr = vif.araddr;
        item.rdata = vif.rdata;
        // Broadcast the item
        ap.write(item);
        `uvm_info("MON", $sformatf("Observed READ: Addr=0x%0h, Data=0x%0h", item.addr, item.rdata), UVM_HIGH)
      end
    end
  endtask

endclass
