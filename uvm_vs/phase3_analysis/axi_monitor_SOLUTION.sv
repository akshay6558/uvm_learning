`ifndef AXI_MONITOR_SOLUTION_SV
`define AXI_MONITOR_SOLUTION_SV

class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // Virtual interface handle
  virtual axi_if vif;

  // TODO 1: Declare an analysis port for 'axi_seq_item' named 'item_collected_port'
  uvm_analysis_port #(axi_seq_item) item_collected_port;

  function new(string name = "axi_monitor", uvm_component parent = null);
    super.new(name, parent);
    // TODO 2: Instantiate 'item_collected_port'
    item_collected_port = new("item_collected_port", this);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("MON", "Could not get virtual interface")
    end
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item item;

    forever begin
      // Wait for a valid transaction (e.g., VALID & READY)
      @(posedge vif.clk);

      if (vif.valid && vif.ready) begin
        // TODO 3: Create a new instance of 'axi_seq_item' named 'item'
        item = axi_seq_item::type_id::create("item");

        // Populate the item with data from the virtual interface
        item.addr  = vif.addr;
        item.wdata = vif.wdata;
        item.write_enable = vif.write_enable;

        // TODO 4: Broadcast the 'item' via 'item_collected_port' using the write() function
        item_collected_port.write(item);

        `uvm_info("MON", $sformatf("Collected transaction: ADDR=0x%0h, DATA=0x%0h, WE=%0b",
                                   item.addr, item.wdata, item.write_enable), UVM_HIGH)
      end
    end
  endtask
endclass

`endif
