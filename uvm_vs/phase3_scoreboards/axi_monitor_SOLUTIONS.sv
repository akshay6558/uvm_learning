class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // TODO 1: Declare the analysis port (parameterized with axi_seq_item)
  uvm_analysis_port #(axi_seq_item) ap;

  virtual axi_if vif;

  function new(string name = "axi_monitor", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 2: Instantiate the analysis port
    ap = new("ap", this);

    if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif))
      `uvm_fatal("NOVIF", "Virtual interface must be set for monitor")
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item item;

    forever begin
      // Wait for posedge clock
      @(posedge vif.clk);

      // TODO 3: Check for valid handshake (valid AND ready are high)
      if (vif.valid && vif.ready) begin
        // Use factory to create item
        item = axi_seq_item::type_id::create("item");

        // Populate item with bus data
        item.addr = vif.addr;
        item.write_enable = vif.write_enable;
        if (vif.write_enable) begin
          item.wdata = vif.wdata;
        end else begin
          item.rdata = vif.rdata;
          item.rresp = vif.rresp;
        end
        item.bresp = vif.bresp;

        // TODO 4: Broadcast the transaction using the analysis port
        ap.write(item);

        `uvm_info("MON", $sformatf("Captured Trans: %s", item.convert2string()), UVM_HIGH)
      end
    end
  endtask
endclass
