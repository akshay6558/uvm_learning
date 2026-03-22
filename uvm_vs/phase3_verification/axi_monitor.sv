class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // Virtual interface handle
  virtual axi_if vif;

  // Analysis port to broadcast captured transactions
  uvm_analysis_port #(axi_seq_item) ap;

  function new(string name = "axi_monitor", uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 1: Create the analysis port instance
    // Syntax: ap = new("ap", this);


    if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal(get_type_name(), "Failed to get virtual interface")
    end
  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item item;

    forever begin
      @(posedge vif.clk);

      // TODO 2: Check for a Write Address Handshake
      // Hint: Both awvalid and awready must be high
      if (/* YOUR CODE HERE */) begin
        item = axi_seq_item::type_id::create("item");

        // TODO 3: Populate the item with captured data
        // item.addr = vif.awaddr;
        // item.write_enable = 1;


        // Wait for write data
        wait_for_wdata(item);

        // Wait for write response
        wait_for_bresp(item);

        // TODO 4: Broadcast the captured item
        // ap.write(item);


        `uvm_info(get_type_name(), $sformatf("Captured WRITE: Addr=0x%0h, Data=0x%0h", item.addr, item.wdata), UVM_LOW)
      end

      // Capture Read Address Handshake
      if (vif.arvalid && vif.arready) begin
        item = axi_seq_item::type_id::create("item");
        item.addr = vif.araddr;
        item.write_enable = 0;

        wait_for_rdata(item);

        ap.write(item);
        `uvm_info(get_type_name(), $sformatf("Captured READ: Addr=0x%0h, Data=0x%0h, Resp=0x%0h", item.addr, item.rdata, item.rresp), UVM_LOW)
      end
    end
  endtask

  // Helper tasks to capture data and responses (simplified for this example)
  virtual task wait_for_wdata(axi_seq_item item);
    do begin
      @(posedge vif.clk);
    end while (!(vif.wvalid && vif.wready));
    item.wdata = vif.wdata;
  endtask

  virtual task wait_for_bresp(axi_seq_item item);
    do begin
      @(posedge vif.clk);
    end while (!(vif.bvalid && vif.bready));
  endtask

  virtual task wait_for_rdata(axi_seq_item item);
    do begin
      @(posedge vif.clk);
    end while (!(vif.rvalid && vif.rready));
    item.rdata = vif.rdata;
    item.rresp = vif.rresp;
  endtask

endclass
