class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // TODO 1: Declare a virtual interface handle for AXI interface
  // virtual axi_if vif;

  // TODO 2: Declare a uvm_analysis_port parameterized with axi_seq_item
  // uvm_analysis_port#(axi_seq_item) ap;

  function new(string name = "axi_monitor", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 3: Create the analysis port
    // ap = new("ap", this);

    // TODO 4: Get the virtual interface from the uvm_config_db
    // if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif))
    //   `uvm_fatal("MON_VIF_ERR", "Virtual interface not found for monitor")
  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item monitored_item;

    forever begin
      monitored_item = axi_seq_item::type_id::create("monitored_item");

      // Wait for a valid transaction handshake (valid AND ready)
      // Note: A real monitor would handle address, data, and response phases separately.
      // For this learning exercise, we assume a simplified atomic handshake.
      @(posedge vif.clk);
      wait(vif.valid && vif.ready);

      // TODO 5: Sample the interface signals into the monitored_item
      // monitored_item.addr = vif.addr;
      // monitored_item.wdata = vif.wdata;
      // monitored_item.write_enable = vif.write_enable;
      // monitored_item.rdata = vif.rdata;

      `uvm_info("MON", $sformatf("Observed transaction: Addr=%0h", monitored_item.addr), UVM_HIGH)

      // TODO 6: Write the monitored_item to the analysis port to broadcast it
      // ap.write(monitored_item);
    end
  endtask
endclass
