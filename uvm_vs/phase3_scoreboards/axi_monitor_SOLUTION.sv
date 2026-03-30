//==============================================================================
// File: axi_monitor_SOLUTION.sv
// Description: AXI Monitor Solution - Complete implementation
// Author: [Your Name]
// Phase: 3 (Scoreboards and Monitors)
//==============================================================================

class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  virtual axi_if vif;

  //----------------------------------------------------------------------------
  // SOLUTION 1: Declare the Analysis Port
  //----------------------------------------------------------------------------
  uvm_analysis_port #(axi_seq_item) ap;

  function new(string name = "axi_monitor", uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NOVIF", {"Virtual interface must be set for: ", get_full_name(), ".vif"})
    end

    //----------------------------------------------------------------------------
    // SOLUTION 2: Create the Analysis Port
    //----------------------------------------------------------------------------
    ap = new("ap", this);
  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item tr;

    forever begin
      @(posedge vif.clk);

      //----------------------------------------------------------------------------
      // SOLUTION 3: Implement AXI Handshake Observation
      // Check if both valid and ready are high
      //----------------------------------------------------------------------------
      if (vif.awvalid && vif.awready) begin

        tr = axi_seq_item::type_id::create("tr");

        // Note: Real AXI protocol is more complex with separate address, data, and response channels.
        // This is a simplified example combining them into one logical transaction for learning.
        tr.addr = vif.awaddr;
        tr.data = vif.wdata;
        tr.write_enable = 1;

        `uvm_info(get_type_name(), $sformatf("Monitored Write: Addr=0x%0h, Data=0x%0h", tr.addr, tr.data), UVM_HIGH)

        //----------------------------------------------------------------------------
        // SOLUTION 4: Broadcast the transaction via the analysis port
        //----------------------------------------------------------------------------
        ap.write(tr);
      end

      // Simplified Read Observation (Assuming address and data channels align for learning)
      if (vif.arvalid && vif.arready) begin
        tr = axi_seq_item::type_id::create("tr");
        tr.addr = vif.araddr;
        tr.data = vif.rdata; // Again, simplified assumption
        tr.write_enable = 0;

        `uvm_info(get_type_name(), $sformatf("Monitored Read: Addr=0x%0h, Data=0x%0h", tr.addr, tr.data), UVM_HIGH)

        ap.write(tr);
      end
    end
  endtask
endclass
