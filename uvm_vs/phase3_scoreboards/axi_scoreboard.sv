`uvm_analysis_imp_decl(_master)
`uvm_analysis_imp_decl(_slave)

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // ------------------------------------------------------------------------
  // TODO 1: Declare the Analysis Implementation Ports (Exports)
  // ------------------------------------------------------------------------
  // Declare two analysis exports.
  // One to receive from the master monitor (name it: item_collected_export_master)
  // One to receive from the slave monitor  (name it: item_collected_export_slave)
  // Use the macros defined at the top of the file:
  // uvm_analysis_imp_master and uvm_analysis_imp_slave
  // Both ports should be parameterized to <axi_seq_item, axi_scoreboard>

  // YOUR CODE HERE


  // Storage for predicting responses (Memory Map)
  int memory_map[int];

  // ------------------------------------------------------------------------
  // TODO 2: Build Phase
  // ------------------------------------------------------------------------
  function new(string name = "axi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // Instantiate the two analysis exports created in TODO 1

    // YOUR CODE HERE

  endfunction

  // ------------------------------------------------------------------------
  // TODO 3: Implement write_master()
  // ------------------------------------------------------------------------
  // This function is called automatically when the MASTER monitor broadcasts a transaction.
  // We use this to act as a predictor and update our internal memory model.
  virtual function void write_master(axi_seq_item item);
    `uvm_info(get_type_name(), $sformatf("Received Transaction from Master: Addr=0x%0h, Write=%0b, Data=0x%0h",
                                          item.addr, item.write_enable, item.wdata), UVM_HIGH)

    // Check if the transaction is a write operation
    // If it is, update the 'memory_map' at 'item.addr' with 'item.wdata'

    // YOUR CODE HERE

  endfunction

  // ------------------------------------------------------------------------
  // TODO 4: Implement write_slave()
  // ------------------------------------------------------------------------
  // This function is called automatically when the SLAVE monitor broadcasts a transaction.
  // We use this to check the actual response from the DUT against our predicted model.
  virtual function void write_slave(axi_seq_item item);
    `uvm_info(get_type_name(), $sformatf("Received Transaction from Slave: Addr=0x%0h, Write=%0b, RData=0x%0h",
                                          item.addr, item.write_enable, item.rdata), UVM_HIGH)

    // Only perform checking on READ operations.
    if (!item.write_enable) begin
      // Check if the address exists in our memory_map.
      // If it exists:
      //   Compare item.rdata against memory_map[item.addr]
      //   If they match, use `uvm_info to print a PASS message.
      //   If they don't match, use `uvm_error to print a FAIL message (show expected vs actual).
      // If it does NOT exist:
      //   Just print an info message saying the address was read before being written.

      // YOUR CODE HERE

    end
  endfunction

endclass
