class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // TODO 1: Declare the virtual interface (axi_if)
  // Use 'vif' as the handle name
  virtual axi_if vif;

  // TODO 2: Declare the analysis port
  // It should be parameterized with axi_seq_item
  // Name it 'ap'
  uvm_analysis_port #(axi_seq_item) ap;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 3: Instantiate the analysis port
    ap = new("ap", this);

    // TODO 4: Get the virtual interface from the config_db
    // Throw a uvm_fatal error if it's not found
    if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NOVIF", {"virtual interface must be set for: ", get_full_name(), ".vif"});
    end
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item item;

    forever begin
      // Wait for a valid transaction start (e.g., AWVALID or ARVALID)
      @(posedge vif.clk);

      // TODO 5: Implement logic to capture a Write transaction
      if (vif.awvalid && vif.awready) begin
        item = axi_seq_item::type_id::create("item");
        item.write_enable = 1;
        item.addr = vif.awaddr;

        // Wait for data phase
        do begin
          @(posedge vif.clk);
        end while (!(vif.wvalid && vif.wready));

        item.wdata = vif.wdata;
        ap.write(item);
        `uvm_info("MON", $sformatf("Observed WRITE: Addr=0x%0h, Data=0x%0h", item.addr, item.wdata), UVM_HIGH)
      end

      // TODO 6: Implement logic to capture a Read transaction
      else if (vif.arvalid && vif.arready) begin
        item = axi_seq_item::type_id::create("item");
        item.write_enable = 0;
        item.addr = vif.araddr;

        // Wait for data/response phase
        do begin
          @(posedge vif.clk);
        end while (!(vif.rvalid && vif.rready));

        item.rdata = vif.rdata;
        ap.write(item);
        `uvm_info("MON", $sformatf("Observed READ: Addr=0x%0h, Data=0x%0h", item.addr, item.rdata), UVM_HIGH)
      end

    end
  endtask

endclass
