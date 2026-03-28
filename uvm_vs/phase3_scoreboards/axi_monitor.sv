//==============================================================================
// File: axi_monitor.sv
// Description: AXI Monitor - Observes bus activity and broadcasts transactions
// Author: [Your Name]
// Date: [Current Date]
//==============================================================================

class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  //----------------------------------------------------------------------------
  // Virtual Interface
  //----------------------------------------------------------------------------
  virtual axi_if vif;  // Will be connected to DUT signals

  //----------------------------------------------------------------------------
  // TODO 1.1: Declare Analysis Port
  // Declare a uvm_analysis_port parameterized with axi_seq_item named 'ap'
  //----------------------------------------------------------------------------
  // YOUR CODE HERE


  //----------------------------------------------------------------------------
  // Constructor
  //----------------------------------------------------------------------------
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction


  //----------------------------------------------------------------------------
  // Build Phase: Get virtual interface from config_db
  //----------------------------------------------------------------------------
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif))
      `uvm_fatal("NOVIF", "Virtual interface not found in monitor!")

    //--------------------------------------------------------------------------
    // TODO 1.2: Instantiate Analysis Port
    // Create the 'ap' analysis port here
    //--------------------------------------------------------------------------
    // YOUR CODE HERE

  endfunction


  //----------------------------------------------------------------------------
  // Run Phase: Monitor bus activity continuously
  //----------------------------------------------------------------------------
  virtual task run_phase(uvm_phase phase);
    axi_seq_item item;

    // Wait for reset to be released
    wait(vif.rst_n == 0);
    wait(vif.rst_n == 1);

    forever begin
      item = axi_seq_item::type_id::create("item");

      //------------------------------------------------------------------------
      // TODO 1.3: Wait for a valid transaction on the bus
      // For simplicity, wait for either awvalid/awready (write) or arvalid/arready (read)
      // Then sample the address, data, and response.
      //
      // Hints:
      // - Write check: (vif.awvalid == 1 && vif.awready == 1)
      // - Read check: (vif.arvalid == 1 && vif.arready == 1)
      //------------------------------------------------------------------------

      // Basic observation logic (replace with your code):
      @(posedge vif.clk);

      if (vif.awvalid && vif.awready) begin
        // It's a write transaction!
        item.write_enable = 1;
        item.addr = vif.awaddr;

        // Wait for data channel handshake
        // ... (YOUR CODE HERE to wait for wvalid/wready and capture wdata) ...


        // Wait for response channel handshake
        // ... (YOUR CODE HERE to wait for bvalid/bready and capture bresp) ...


        //----------------------------------------------------------------------
        // TODO 1.4: Broadcast the collected item
        // Use the write() method of the analysis port
        //----------------------------------------------------------------------
        // YOUR CODE HERE


      end
      else if (vif.arvalid && vif.arready) begin
        // It's a read transaction!
        item.write_enable = 0;
        item.addr = vif.araddr;

        // Wait for read data channel handshake
        // ... (YOUR CODE HERE to wait for rvalid/rready and capture rdata and rresp) ...


        // Broadcast the item
        // YOUR CODE HERE

      end
    end
  endtask

endclass
