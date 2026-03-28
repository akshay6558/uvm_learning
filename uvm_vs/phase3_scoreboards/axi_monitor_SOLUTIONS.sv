//==============================================================================
// File: axi_monitor_SOLUTIONS.sv
// Description: AXI Monitor - Solutions for Phase 3
//==============================================================================

class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  virtual axi_if vif;

  // TODO 1.1 SOLUTION: Declare Analysis Port
  uvm_analysis_port#(axi_seq_item) ap;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif))
      `uvm_fatal("NOVIF", "Virtual interface not found in monitor!")

    // TODO 1.2 SOLUTION: Instantiate Analysis Port
    ap = new("ap", this);
  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item item;

    wait(vif.rst_n == 0);
    wait(vif.rst_n == 1);

    forever begin
      @(posedge vif.clk);

      // Check for Write Address Handshake
      if (vif.awvalid && vif.awready) begin
        item = axi_seq_item::type_id::create("item");
        item.write_enable = 1;
        item.addr = vif.awaddr;

        // Wait for Data Handshake
        wait(vif.wvalid && vif.wready);
        item.wdata = vif.wdata;
        @(posedge vif.clk); // Advance clock

        // Wait for Response Handshake
        wait(vif.bvalid && vif.bready);
        item.bresp = vif.bresp;
        @(posedge vif.clk);

        `uvm_info(get_type_name(), $sformatf("Monitor Collected Write: Addr=%0h, Data=%0h, Resp=%0h", item.addr, item.wdata, item.bresp), UVM_HIGH)

        // TODO 1.4 SOLUTION: Broadcast the collected item
        ap.write(item);
      end
      // Check for Read Address Handshake
      else if (vif.arvalid && vif.arready) begin
        item = axi_seq_item::type_id::create("item");
        item.write_enable = 0;
        item.addr = vif.araddr;

        // Wait for Read Data Handshake
        wait(vif.rvalid && vif.rready);
        item.rdata = vif.rdata;
        item.rresp = vif.rresp;
        @(posedge vif.clk);

        `uvm_info(get_type_name(), $sformatf("Monitor Collected Read: Addr=%0h, Data=%0h, Resp=%0h", item.addr, item.rdata, item.rresp), UVM_HIGH)

        // Broadcast the item
        ap.write(item);
      end
    end
  endtask

endclass
