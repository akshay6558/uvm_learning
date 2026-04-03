//==============================================================================
// File: axi_monitor.sv
// Description: AXI Monitor - Observes bus and broadcasts transactions
// Author: [Your Name]
// Date: [Current Date]
//==============================================================================

class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // Virtual Interface
  virtual axi_if vif;

  //----------------------------------------------------------------------------
  // TODO 1: Declare the TLM Analysis Port
  // Hint: It should broadcast 'axi_seq_item' objects
  //----------------------------------------------------------------------------

  // YOUR CODE HERE


  // Constructor
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  // Build Phase
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    //--------------------------------------------------------------------------
    // TODO 2: Create the Analysis Port
    //--------------------------------------------------------------------------

    // YOUR CODE HERE


    // Get virtual interface
    if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif))
      `uvm_fatal("NOVIF", "Virtual interface not found!")
  endfunction

  // Run Phase
  virtual task run_phase(uvm_phase phase);
    axi_seq_item trans;

    wait(vif.rst_n == 1); // Wait for reset to finish

    forever begin
      trans = axi_seq_item::type_id::create("trans");

      // A simplified sequence of monitoring for a write transaction:
      // Note: A real AXI monitor uses fork/join to monitor channels concurrently.
      // This is sequential for learning purposes.

      // 1. Wait for Address Channel Handshake
      @(posedge vif.clk iff (vif.awvalid && vif.awready));
      trans.addr = vif.awaddr;
      trans.write_enable = 1;

      // 2. Wait for Data Channel Handshake
      @(posedge vif.clk iff (vif.wvalid && vif.wready));
      trans.data = vif.wdata;

      // 3. Wait for Response Channel Handshake
      @(posedge vif.clk iff (vif.bvalid && vif.bready));
      trans.bresp = vif.bresp;

      `uvm_info(get_type_name(), $sformatf("Monitored Write Transaction: Addr=0x%0h, Data=0x%0h, Resp=%0d", trans.addr, trans.data, trans.bresp), UVM_HIGH)

      //------------------------------------------------------------------------
      // TODO 3: Broadcast the assembled transaction
      // Hint: Use the write() method on your analysis port
      //------------------------------------------------------------------------

      // YOUR CODE HERE

    end
  endtask

endclass
