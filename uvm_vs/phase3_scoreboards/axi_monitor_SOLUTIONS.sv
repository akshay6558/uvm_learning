`ifndef AXI_MONITOR_SOLUTIONS_SV
`define AXI_MONITOR_SOLUTIONS_SV

class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // Virtual interface to DUT
  virtual axi_if vif;

  // Analysis port to broadcast transactions to scoreboard/coverage
  uvm_analysis_port#(axi_seq_item) ap;

  function new(string name = "axi_monitor", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NOVIF", {"virtual interface must be set for: ", get_full_name(), ".vif"});
    end

    ap = new("ap", this);
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item item;

    forever begin
      // Wait for clock edge
      @(posedge vif.clk);

      // Check for valid handshake (both valid and ready are high)
      if (vif.valid && vif.ready) begin
        item = axi_seq_item::type_id::create("item");

        // Sample address, data, and control signals
        item.addr = vif.addr;
        item.write_enable = vif.write_enable;

        if (item.write_enable) begin
            item.wdata = vif.wdata;
        end else begin
            item.rdata = vif.rdata;
        end

        // Broadcast the transaction via the analysis port
        ap.write(item);

        `uvm_info(get_type_name(), $sformatf("Monitor sampled transaction: Addr=%0h, Write=%0b", item.addr, item.write_enable), UVM_HIGH)
      end
    end
  endtask

endclass

`endif
