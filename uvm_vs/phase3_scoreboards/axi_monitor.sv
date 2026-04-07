//==============================================================================
// File: axi_monitor.sv
// Description: Practice file for AXI Monitor implementation
//==============================================================================

class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // Virtual Interface
  virtual axi_if vif;

  //----------------------------------------------------------------------------
  // TODO 1: Declare an Analysis Port
  // Hint: Use uvm_analysis_port parameterized with axi_seq_item
  // Name it 'item_collected_port'
  //----------------------------------------------------------------------------
  // YOUR CODE HERE


  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // Get virtual interface
    if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif))
      `uvm_fatal("NOVIF", "Virtual interface not found in monitor!")

    //----------------------------------------------------------------------------
    // TODO 2: Instantiate the Analysis Port
    //----------------------------------------------------------------------------
    // YOUR CODE HERE

  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item collected_item;

    `uvm_info(get_type_name(), "Monitor started", UVM_LOW)

    forever begin
      collected_item = axi_seq_item::type_id::create("collected_item");

      //----------------------------------------------------------------------------
      // TODO 3: Monitor logic
      // Wait for a valid AXI transaction on the bus (simplified)
      // Capture the address, data, and whether it's a read or write
      //----------------------------------------------------------------------------
      // YOUR CODE HERE
      // Note: This is a simplified representation.
      // You'd typically have separate logic/forks for AW, W, B, AR, R channels




      //----------------------------------------------------------------------------
      // TODO 4: Write to Analysis Port
      // Broadcast the collected item to subscribers
      //----------------------------------------------------------------------------
      // YOUR CODE HERE

    end
  endtask
endclass
