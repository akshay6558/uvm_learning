//==============================================================================
// File: axi_coverage.sv
// Description: AXI Functional Coverage Collector
//==============================================================================

class axi_coverage extends uvm_subscriber #(axi_seq_item);

  //----------------------------------------------------------------------------
  // TODO 1: Declare a covergroup
  // Create coverage bins for address range and write_enable
  //----------------------------------------------------------------------------

  // YOUR CODE HERE
  // covergroup axi_cg;
  // ...
  // endgroup


  `uvm_component_utils(axi_coverage)

  function new(string name = "axi_coverage", uvm_component parent = null);
    super.new(name, parent);
    // TODO: Instantiate the covergroup
  endfunction

  //----------------------------------------------------------------------------
  // TODO 2: Implement the write() method required by uvm_subscriber
  // The method must accept a transaction of type axi_seq_item
  // Call the covergroup's sample() method here
  //----------------------------------------------------------------------------

  // YOUR CODE HERE
  // virtual function void write(axi_seq_item t);
  // ...
  // endfunction

endclass
