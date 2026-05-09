//==============================================================================
// MODULE: AXI Monitor (Solution)
//==============================================================================

class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  //----------------------------------------------------------------------------
  // Analysis Port
  //----------------------------------------------------------------------------
  uvm_analysis_port #(axi_seq_item) item_collected_port;

  // Virtual interface handle
  virtual axi_if vif;

  //----------------------------------------------------------------------------
  // Constructor
  //----------------------------------------------------------------------------
  function new(string name = "axi_monitor", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  //----------------------------------------------------------------------------
  // Build Phase
  //----------------------------------------------------------------------------
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NOVIF", {"Virtual interface must be set for: ", get_full_name(), ".vif"});
    end

    item_collected_port = new("item_collected_port", this);
  endfunction

  //----------------------------------------------------------------------------
  // Run Phase
  //----------------------------------------------------------------------------
  virtual task run_phase(uvm_phase phase);
    axi_seq_item item;

    forever begin
      @(posedge vif.clk);

      // Check for AXI Handshake (Valid AND Ready)
      if (vif.valid && vif.ready) begin
        item = axi_seq_item::type_id::create("item");

        // Sample data from interface
        item.addr         = vif.addr;
        item.write_enable = vif.write_enable;

        if (vif.write_enable) begin
          item.wdata = vif.wdata;
        end else begin
          item.rdata = vif.rdata;
        end

        // Broadcast the transaction to subscribers (like scoreboard)
        `uvm_info(get_type_name(), $sformatf("Sampled Transaction: Addr=0x%0h, WE=%0b", item.addr, item.write_enable), UVM_HIGH)
        item_collected_port.write(item);
      end
    end
  endtask

endclass
