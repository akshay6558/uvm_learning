`ifndef AXI_MONITOR_SV
`define AXI_MONITOR_SV

class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // Virtual interface to DUT
  virtual axi_if vif;

  // Analysis port to broadcast transactions to scoreboard/coverage
  // TODO 1: Declare a uvm_analysis_port parameterised with axi_seq_item named 'ap'

  function new(string name = "axi_monitor", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 2: Get the virtual interface from the config_db
    // Hint: uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)

    // TODO 3: Create the analysis port 'ap'
    // Hint: ap = new("ap", this);
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item item;

    forever begin
      // Wait for clock edge
      @(posedge vif.clk);

      // TODO 4: Check if there is a valid transaction handshake on the interface
      // A transaction is valid when both 'valid' and 'ready' signals are high
      // If valid, sample the interface signals into the 'item' object

      // Example template:
      /*
      if (vif.valid && vif.ready) begin
        item = axi_seq_item::type_id::create("item");

        // TODO 5: Sample address, data, and control signals from vif into item
        item.addr = vif.addr;
        // Sample wdata/rdata based on write_enable...

        // TODO 6: Write the item to the analysis port
        // Hint: ap.write(item);
      end
      */
    end
  endtask

endclass

`endif
