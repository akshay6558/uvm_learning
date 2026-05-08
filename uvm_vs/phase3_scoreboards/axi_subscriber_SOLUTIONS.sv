//==============================================================================
// File: axi_subscriber_SOLUTIONS.sv
// Description: SOLUTION - AXI Subscriber
//==============================================================================

//------------------------------------------------------------------------------
// TODO 5: Inherit from uvm_subscriber
//------------------------------------------------------------------------------
class axi_subscriber extends uvm_subscriber#(axi_seq_item);
  `uvm_component_utils(axi_subscriber)

  axi_seq_item cov_item;

  //----------------------------------------------------------------------------
  // TODO 6: Define a covergroup
  //----------------------------------------------------------------------------
  covergroup cg_axi_trans;
    cp_we: coverpoint cov_item.write_enable {
      bins write_trans = {1};
      bins read_trans  = {0};
    }
    cp_burst: coverpoint cov_item.burst_length {
      bins single = {1};
      bins short  = {[2:8]};
      bins long   = {[9:16]};
    }
    cross cp_we, cp_burst;
  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    cg_axi_trans = new();
  endfunction

  //----------------------------------------------------------------------------
  // TODO 6.1: Implement write() function
  //----------------------------------------------------------------------------
  function void write(axi_seq_item t);
    cov_item = t;
    cg_axi_trans.sample();
  endfunction

endclass
