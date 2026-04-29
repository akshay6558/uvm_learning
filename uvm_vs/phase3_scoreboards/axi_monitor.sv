//==============================================================================
// File: axi_monitor.sv
// Description: AXI Monitor for observing AXI transactions
//==============================================================================

class axi_monitor extends uvm_monitor;

  //----------------------------------------------------------------------------
  // TODO 1: Declare the analysis port
  // Hint: Use uvm_analysis_port parameterized with axi_seq_item
  //----------------------------------------------------------------------------
  // YOUR CODE HERE


  virtual axi_if vif;

  `uvm_component_utils(axi_monitor)

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    //--------------------------------------------------------------------------
    // TODO 2: Instantiate the analysis port
    //--------------------------------------------------------------------------
    // YOUR CODE HERE


    if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif))
      `uvm_fatal("NO_VIF", "Virtual interface not found")
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item txn;

    forever begin
      @(posedge vif.clk);

      //------------------------------------------------------------------------
      // TODO 3: Implement the monitor logic to capture a Write transaction
      // Hint: Wait for AWVALID and AWREADY to be 1.
      //       Then capture addr and write_enable.
      //       Then wait for WVALID and WREADY to be 1.
      //       Then capture wdata.
      //------------------------------------------------------------------------
      // YOUR CODE HERE
      /*
      if (vif.awvalid && vif.awready) begin
        txn = axi_seq_item::type_id::create("txn");
        // capture addr and write_enable

        // wait for data handshake and capture wdata

        //----------------------------------------------------------------------
        // TODO 4: Broadcast the transaction
        // Hint: Use the write() method of your analysis port
        //----------------------------------------------------------------------
        // YOUR CODE HERE
      end
      */

    end
  endtask

endclass
