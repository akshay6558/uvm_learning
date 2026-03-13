//==============================================================================
// File: axi_coverage.sv
// Description: Functional Coverage Component for AXI
// Author: [Your Name]
// Date: [Date]
//==============================================================================

`ifndef AXI_COVERAGE_SV
`define AXI_COVERAGE_SV

class axi_coverage extends uvm_subscriber#(axi_seq_item);

  //----------------------------------------------------------------------------
  // TODO 1: Declare the transaction item to sample
  //----------------------------------------------------------------------------

  // YOUR CODE HERE


  //----------------------------------------------------------------------------
  // TODO 2: Define the covergroup
  // Hint:
  // - Cover `addr` with bins for low, mid, and high ranges
  // - Cover `write_enable` for read/write
  // - Create a cross of `addr` and `write_enable`
  //----------------------------------------------------------------------------
  covergroup axi_cg;
    // YOUR CODE HERE


  endgroup

  `uvm_component_utils(axi_coverage)

  // Constructor
  function new(string name = "axi_coverage", uvm_component parent = null);
    super.new(name, parent);
    // Instantiate the covergroup
    axi_cg = new();
  endfunction

  //----------------------------------------------------------------------------
  // TODO 3: Implement the write() method for the subscriber
  // Hint: Store the transaction item and sample the covergroup
  //----------------------------------------------------------------------------
  virtual function void write(axi_seq_item t);
    // YOUR CODE HERE


  endfunction

endclass

`endif
