`ifndef AXI_COVERAGE_SV
`define AXI_COVERAGE_SV

class axi_coverage extends uvm_subscriber #(axi_seq_item);
  `uvm_component_utils(axi_coverage)

  // TODO 1: Declare a covergroup named 'axi_cg'.
  // It should contain coverpoints for:
  // - write_enable (0 for read, 1 for write)
  // - addr (divide into meaningful bins, e.g., low, mid, high)
  // - bresp (for write responses)
  // - rresp (for read responses)
  // Also create a cross coverage between write_enable and addr.


  function new(string name="axi_coverage", uvm_component parent=null);
    super.new(name, parent);
    // TODO 2: Instantiate the covergroup here.

  endfunction

  virtual function void write(axi_seq_item t);
    // TODO 3: Sample the covergroup using the transaction 't'.
    // Note: You may need to assign 't' to a local property if your
    // covergroup samples from a class property rather than directly from 't'.

  endfunction

endclass

`endif
