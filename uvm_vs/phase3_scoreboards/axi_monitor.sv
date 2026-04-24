//==============================================================================
// File: axi_monitor.sv
// Description: AXI Transaction Monitor
//==============================================================================

class axi_monitor extends uvm_monitor;

  //----------------------------------------------------------------------------
  // TODO 1: Declare an analysis port to broadcast transactions
  // Hint: Use uvm_analysis_port parameterized with your transaction type (axi_seq_item)
  //----------------------------------------------------------------------------

  // YOUR CODE HERE


  // Virtual interface handle
  virtual axi_if vif;

  `uvm_component_utils(axi_monitor)

  function new(string name = "axi_monitor", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    //----------------------------------------------------------------------------
    // TODO 2: Create the analysis port
    // Hint: Use new() to instantiate the port you declared above
    //----------------------------------------------------------------------------

    // YOUR CODE HERE


    if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif))
      `uvm_fatal("NOVIF", {"virtual interface must be set for: ", get_full_name(), ".vif"});
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item tr;

    forever begin
      //----------------------------------------------------------------------------
      // TODO 3: Wait for a valid transaction on the bus
      // Hint: Wait for positive edge of clock where valid and ready are both high.
      // (Assume a simplified handshake for this exercise)
      //----------------------------------------------------------------------------

      // YOUR CODE HERE


      // Create a new transaction object
      tr = axi_seq_item::type_id::create("tr");

      //----------------------------------------------------------------------------
      // TODO 4: Sample the bus signals into the transaction object
      // Hint: tr.addr = vif.addr, etc. Then broadcast it using the analysis port.
      //----------------------------------------------------------------------------

      // YOUR CODE HERE


      `uvm_info(get_type_name(), $sformatf("Monitor sampled transaction: %s", tr.convert2string()), UVM_HIGH)
    end
  endtask

endclass
