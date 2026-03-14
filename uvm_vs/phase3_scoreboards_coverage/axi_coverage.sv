`ifndef AXI_COVERAGE_SV
`define AXI_COVERAGE_SV

// include transaction type
// `include "../phase1_foundation/axi_seq_item.sv"

// TODO 4: Extend the class from uvm_subscriber parameterized with axi_seq_item
class axi_coverage /* extends ... */;
  `uvm_component_utils(axi_coverage)

  // Declare a transaction handle to hold the incoming item for sampling
  axi_seq_item m_item;

  // TODO 5: Define a covergroup named cg_axi_transaction
  // 1. Create a coverpoint for write_enable (bins: write_op=1, read_op=0)
  // 2. Create a coverpoint for bresp (bins: okay=0, exokay=1, slverr=2, decerr=3)
  // 3. Create a cross between the write_enable coverpoint and the bresp coverpoint
  /*
  covergroup cg_axi_transaction;
    // ...
  endgroup
  */

  function new(string name, uvm_component parent);
    super.new(name, parent);
    // Instantiate the covergroup
    // cg_axi_transaction = new();
  endfunction

  // TODO 6: Implement the required write() function for the subscriber
  // 1. Assign the incoming transaction 't' to 'm_item'
  // 2. Call the sample() method on your covergroup
  /*
  virtual function void write(axi_seq_item t);
    // ...
  endfunction
  */

endclass
`endif
