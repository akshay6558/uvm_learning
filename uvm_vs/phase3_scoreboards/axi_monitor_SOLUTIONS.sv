class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // Virtual interface handle
  virtual axi_if vif;

  // Analysis port to broadcast transactions
  uvm_analysis_port#(axi_seq_item) item_collected_port;

  // Constructor
  function new(string name = "axi_monitor", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  // Build Phase
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // Create the analysis port
    item_collected_port = new("item_collected_port", this);

    // Get the virtual interface from config_db
    if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NOVIF", "Virtual interface not found in config_db for monitor")
    end
  endfunction

  // Run Phase
  virtual task run_phase(uvm_phase phase);
    axi_seq_item trans;

    forever begin
      @(posedge vif.clk);

      // Wait for reset to deassert
      if (vif.rst_n === 1'b0) continue;

      trans = axi_seq_item::type_id::create("trans");

      // Check for Write Transaction
      if (vif.awvalid && vif.awready) begin
        trans.write_enable = 1'b1;
        trans.addr = vif.awaddr;

        // Wait for data phase
        do begin
          @(posedge vif.clk);
        end while (!(vif.wvalid && vif.wready));
        trans.wdata = vif.wdata;

        // Wait for response phase
        do begin
          @(posedge vif.clk);
        end while (!(vif.bvalid && vif.bready));
        trans.bresp = vif.bresp;

        // Broadcast the transaction
        item_collected_port.write(trans);
      end

      // Check for Read Transaction
      else if (vif.arvalid && vif.arready) begin
        trans.write_enable = 1'b0;
        trans.addr = vif.araddr;

        // Wait for data and response phase
        do begin
          @(posedge vif.clk);
        end while (!(vif.rvalid && vif.rready));
        trans.rdata = vif.rdata;
        trans.rresp = vif.rresp;

        // Broadcast the transaction
        item_collected_port.write(trans);
      end
    end
  endtask

endclass
