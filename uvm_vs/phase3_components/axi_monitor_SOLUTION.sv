//==============================================================================
// File: axi_monitor_SOLUTION.sv
// Description: Reference solution for AXI Monitor Component
//==============================================================================

`ifndef AXI_MONITOR_SOLUTION_SV
`define AXI_MONITOR_SOLUTION_SV

class axi_monitor_SOLUTION extends uvm_monitor;

  //----------------------------------------------------------------------------
  // TODO 1 SOLUTION: Declare the analysis port
  //----------------------------------------------------------------------------
  uvm_analysis_port#(axi_seq_item) ap;

  // Virtual interface handle
  virtual axi_if vif;

  `uvm_component_utils(axi_monitor_SOLUTION)

  // Constructor
  function new(string name = "axi_monitor_SOLUTION", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  // Build Phase
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    //--------------------------------------------------------------------------
    // TODO 2 SOLUTION: Instantiate the analysis port
    //--------------------------------------------------------------------------
    ap = new("ap", this);

    // Get virtual interface from config db
    if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NOVIF", "Virtual interface not found in config db")
    end
  endfunction

  // Run Phase
  virtual task run_phase(uvm_phase phase);
    axi_seq_item tr;

    forever begin
      @(posedge vif.clk);

      // Look for write handshake
      if (vif.awvalid && vif.awready && vif.wvalid && vif.wready) begin
        tr = axi_seq_item::type_id::create("tr");

        //----------------------------------------------------------------------
        // TODO 3 SOLUTION: Capture signals into the transaction object `tr`
        //----------------------------------------------------------------------
        tr.addr = vif.awaddr;
        tr.data = vif.wdata;
        tr.write_enable = 1;

        `uvm_info("MON", $sformatf("Captured Write: Addr=%0h, Data=%0h", tr.addr, tr.data), UVM_MEDIUM)

        //----------------------------------------------------------------------
        // TODO 4 SOLUTION: Broadcast the transaction
        //----------------------------------------------------------------------
        ap.write(tr);
      end
      else if (vif.arvalid && vif.arready) begin
        tr = axi_seq_item::type_id::create("tr");

        // Capture read request
        tr.addr = vif.araddr;
        tr.write_enable = 0;

        // Wait for read data handshake
        wait(vif.rvalid && vif.rready);
        @(posedge vif.clk);

        tr.rdata = vif.rdata;
        tr.rresp = vif.rresp;

        `uvm_info("MON", $sformatf("Captured Read: Addr=%0h, Data=%0h", tr.addr, tr.rdata), UVM_MEDIUM)

        // Broadcast
        ap.write(tr);
      end
    end
  endtask

endclass

`endif
