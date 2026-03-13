//==============================================================================
// File: axi_monitor.sv
// Description: AXI Monitor Component
// Author: [Your Name]
// Date: [Date]
//==============================================================================

`ifndef AXI_MONITOR_SV
`define AXI_MONITOR_SV

class axi_monitor extends uvm_monitor;

  //----------------------------------------------------------------------------
  // TODO 1: Declare the analysis port to broadcast captured transactions
  // Hint: Use `uvm_analysis_port` parameterized with `axi_seq_item`
  //----------------------------------------------------------------------------

  // YOUR CODE HERE


  // Virtual interface handle
  virtual axi_if vif;

  `uvm_component_utils(axi_monitor)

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

    //--------------------------------------------------------------------------
    // TODO 2: Instantiate the analysis port
    //--------------------------------------------------------------------------
    // YOUR CODE HERE


    // Get virtual interface from config db
    if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NOVIF", "Virtual interface not found in config db")
    end
  endfunction

  //----------------------------------------------------------------------------
  // Run Phase
  //----------------------------------------------------------------------------
  virtual task run_phase(uvm_phase phase);
    axi_seq_item tr;

    forever begin
      // Wait for clock edge
      @(posedge vif.clk);

      // Check for valid transaction (simplified AXI handshake observation)
      // Look for valid and ready on address channel
      if (vif.awvalid && vif.awready) begin
        tr = axi_seq_item::type_id::create("tr");

        //----------------------------------------------------------------------
        // TODO 3: Capture signals into the transaction object `tr`
        // Hint: Capture `addr`, `data` (from wdata), `write_enable`
        // Note: In real AXI, data handshake might happen later,
        //       but assume simplified parallel handshake for this exercise.
        //----------------------------------------------------------------------

        // YOUR CODE HERE



        `uvm_info("MON", $sformatf("Captured Write: Addr=%0h, Data=%0h", tr.addr, tr.data), UVM_MEDIUM)

        //----------------------------------------------------------------------
        // TODO 4: Broadcast the transaction via the analysis port
        //----------------------------------------------------------------------

        // YOUR CODE HERE


      end
      else if (vif.arvalid && vif.arready) begin
        tr = axi_seq_item::type_id::create("tr");

        // Capture read request
        tr.addr = vif.araddr;
        tr.write_enable = 0;

        // Wait for read data handshake
        wait(vif.rvalid && vif.rready);
        @(posedge vif.clk); // Sync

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
