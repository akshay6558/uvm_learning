class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // TODO 1: Declare an analysis port to broadcast the axi_seq_item
  // Hint: uvm_analysis_port #(axi_seq_item) ap;

  // Virtual interface to observe signals
  virtual axi_if vif;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 2: Create the analysis port using new()

    // Get the virtual interface from config_db
    if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NOVIF", "Virtual interface not set for axi_monitor")
    end
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item item;

    forever begin
      item = axi_seq_item::type_id::create("item");

      // Wait for AXI Handshake (valid & ready)
      // TODO 3: Add the wait condition for AWVALID & AWREADY or ARVALID & ARREADY
      // Hint: @(posedge vif.clk iff (vif.awvalid && vif.awready || vif.arvalid && vif.arready));

      // Sample data
      item.addr = vif.awvalid ? vif.awaddr : vif.araddr;
      item.write_enable = vif.awvalid;
      if (item.write_enable) begin
        item.data = vif.wdata;
      end else begin
        // Wait for RVALID & RREADY for read data
        @(posedge vif.clk iff (vif.rvalid && vif.rready));
        item.data = vif.rdata;
      end

      `uvm_info("MON", $sformatf("Observed transaction: Addr=0x%0h, Write=%0b", item.addr, item.write_enable), UVM_HIGH)

      // TODO 4: Broadcast the transaction using the analysis port
      // Hint: ap.write(item);
    end
  endtask
endclass
