//==============================================================================
// File: axi_subscriber.sv
// Description: AXI Subscriber - Collects functional coverage
// Author: [Your Name]
// Date: January 20, 2026
//==============================================================================

//------------------------------------------------------------------------------
// TODO 5: Inherit from uvm_subscriber parameterized with axi_seq_item
//------------------------------------------------------------------------------
class axi_subscriber extends /* YOUR CODE HERE */;
  `uvm_component_utils(axi_subscriber)

  axi_seq_item cov_item;

  //----------------------------------------------------------------------------
  // TODO 6: Define a covergroup
  // Hint: Cover write_enable and burst_length
  //----------------------------------------------------------------------------
  covergroup cg_axi_trans;
    // YOUR CODE HERE


  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    cg_axi_trans = new();
  endfunction

  //----------------------------------------------------------------------------
  // TODO 6.1: Implement the required write() function from uvm_subscriber
  // Hint: Assign t to cov_item and call cg_axi_trans.sample()
  //----------------------------------------------------------------------------
  function void write(axi_seq_item t);
    // YOUR CODE HERE


  endfunction

endclass
