//==============================================================================
// MODULE: AXI Monitor (Practice)
//==============================================================================
// DESCRIPTION:
// Practice file for implementing a UVM monitor for the AXI protocol.
// The monitor passively samples the interface and broadcasts transactions.
//==============================================================================

class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  //----------------------------------------------------------------------------
  // TODO 1: Declare Analysis Port
  // Declare a uvm_analysis_port parameterized with axi_seq_item.
  // Name it 'item_collected_port'.
  //----------------------------------------------------------------------------
  // YOUR CODE HERE


  // Virtual interface handle
  virtual axi_if vif;

  //----------------------------------------------------------------------------
  // Constructor
  //----------------------------------------------------------------------------
  function new(string name = "axi_monitor", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  //----------------------------------------------------------------------------
  // TODO 2: Build Phase
  // 1. Get the virtual interface ('vif') from the uvm_config_db.
  //    Check if it fails and throw a uvm_fatal error if so.
  // 2. Instantiate the item_collected_port.
  //----------------------------------------------------------------------------
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // YOUR CODE HERE


  endfunction

  //----------------------------------------------------------------------------
  // TODO 3: Run Phase
  // Continuously monitor the interface for valid transactions.
  // Hint: Wait for (vif.valid == 1 && vif.ready == 1) on the rising clock edge.
  // When a handshake occurs, sample the data, pack it into a transaction,
  // and write it to the analysis port.
  //----------------------------------------------------------------------------
  virtual task run_phase(uvm_phase phase);
    axi_seq_item item;

    forever begin
      // YOUR CODE HERE
      // 1. Wait for rising clock edge
      // 2. Check if valid and ready are high
      // 3. Create a new transaction item
      // 4. Copy values from vif to item (addr, wdata/rdata, etc.)
      // 5. Write the item to the analysis port: item_collected_port.write(item)


    end
  endtask

endclass
