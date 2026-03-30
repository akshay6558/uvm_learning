//==============================================================================
// File: axi_monitor.sv
// Description: AXI Monitor - Observes bus activity passively
// Author: [Your Name]
// Phase: 3 (Scoreboards and Monitors)
//==============================================================================

class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // Virtual interface handle
  virtual axi_if vif;

  //----------------------------------------------------------------------------
  // TODO 1: Declare the Analysis Port
  // Hint: uvm_analysis_port #(transaction_type) port_name;
  // Use axi_seq_item as the transaction type.
  //----------------------------------------------------------------------------
  // YOUR CODE HERE

  //----------------------------------------------------------------------------
  // Constructor
  //----------------------------------------------------------------------------
  function new(string name = "axi_monitor", uvm_component parent);
    super.new(name, parent);
  endfunction

  //----------------------------------------------------------------------------
  // Build Phase
  //----------------------------------------------------------------------------
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // Get the virtual interface from the configuration database
    if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NOVIF", {"Virtual interface must be set for: ", get_full_name(), ".vif"})
    end

    //----------------------------------------------------------------------------
    // TODO 2: Create the Analysis Port
    // Hint: port_name = new("port_name", this);
    //----------------------------------------------------------------------------
    // YOUR CODE HERE

  endfunction

  //----------------------------------------------------------------------------
  // Run Phase - Main Observation Loop
  //----------------------------------------------------------------------------
  virtual task run_phase(uvm_phase phase);
    axi_seq_item tr;

    forever begin
      // Wait for the next clock edge to start sampling
      @(posedge vif.clk);

      //----------------------------------------------------------------------------
      // TODO 3: Implement AXI Handshake Observation (Simplified Write)
      // Check if BOTH awvalid and awready are high on this clock edge.
      // If so, a write address transaction is occurring.
      //----------------------------------------------------------------------------
      // if (/* YOUR CODE HERE: Check handshake condition */) begin

        // 1. Create a new transaction item
        // tr = axi_seq_item::type_id::create("tr");

        // 2. Sample data from the bus into the transaction object
        // tr.addr = vif.awaddr;
        // tr.data = vif.wdata; // Assuming data is sent simultaneously for this example
        // tr.write_enable = 1;

        // `uvm_info(get_type_name(), $sformatf("Monitored Write: Addr=0x%0h, Data=0x%0h", tr.addr, tr.data), UVM_HIGH)

        //----------------------------------------------------------------------------
        // TODO 4: Broadcast the transaction
        // Hint: use the write() method of your analysis port.
        //----------------------------------------------------------------------------
        // YOUR CODE HERE

      // end

      // Similarly, you would add logic for Read Handshakes (arvalid && arready)
      // ...
    end
  endtask
endclass
