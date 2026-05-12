class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  virtual axi_if vif;

  // TODO 1: Declare an analysis port for broadcasting axi_seq_item transactions.
  // Name it 'item_collected_port'
  uvm_analysis_port #(axi_seq_item) item_collected_port;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    // TODO 2: Instantiate the analysis port you declared above.
    item_collected_port = new("item_collected_port", this);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif))
      `uvm_fatal("MON", "Could not get vif")
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item tr;

    forever begin
      @(posedge vif.clk);

      // Look for a successful handshake (valid AND ready)
      if (vif.valid && vif.ready) begin
        tr = axi_seq_item::type_id::create("tr");

        // Capture data from interface into transaction
        tr.addr         = vif.addr;
        tr.write_enable = vif.write_enable;
        if (tr.write_enable) begin
           tr.wdata     = vif.wdata;
        end else begin
           tr.rdata     = vif.rdata;
        end

        `uvm_info("MON", $sformatf("Captured Txn: Addr=%0h, WE=%0b", tr.addr, tr.write_enable), UVM_HIGH)

        // TODO 3: Broadcast the captured transaction 'tr' out of the analysis port.
        item_collected_port.write(tr);
      end
    end
  endtask

endclass
