`include "uvm_macros.svh"
import uvm_pkg::*;

class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  virtual axi_if vif;

  // SOLUTION 1.1: Declare a uvm_analysis_port parameterised with axi_seq_item.
  uvm_analysis_port #(axi_seq_item) item_collected_port;

  function new(string name = "axi_monitor", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // Get the virtual interface from the config DB
    if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NO_VIF", "Virtual interface not found in config DB")
    end

    // SOLUTION 1.2: Instantiate the uvm_analysis_port you declared above.
    item_collected_port = new("item_collected_port", this);
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item item;

    forever begin
      item = axi_seq_item::type_id::create("item");

      // Wait for a valid transaction on the bus
      // Simplified AXI handshake observation
      @(posedge vif.clk);

      // We only capture when both valid and ready are high
      if (vif.valid && vif.ready) begin
        // Sample signals into the transaction item
        item.addr         = vif.addr;
        item.wdata        = vif.wdata;
        item.write_enable = vif.write_enable;
        item.burst_len    = vif.burst_len;

        // Wait for response phase to complete
        // For simplicity, we just wait 1 clock cycle here
        @(posedge vif.clk);
        item.rdata = vif.rdata;
        item.bresp = vif.bresp;

        `uvm_info("MON", $sformatf("Captured transaction: Addr=0x%0h, Write=%b", item.addr, item.write_enable), UVM_HIGH)

        // SOLUTION 1.3: Broadcast the sampled 'item' using your analysis port's write() method.
        item_collected_port.write(item);
      end
    end
  endtask

endclass
