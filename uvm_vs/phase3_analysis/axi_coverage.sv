`ifndef AXI_COVERAGE_SV
`define AXI_COVERAGE_SV

// TODO 9: Inherit from uvm_subscriber typed with axi_seq_item
// class axi_coverage extends ...
class axi_coverage; // Replace this line
  `uvm_component_utils(axi_coverage)

  axi_seq_item cov_txn;

  // SystemVerilog Covergroup
  covergroup axi_cg;
    option.per_instance = 1;

    // TODO 10: Create coverpoints
    // cp_write: coverpoint cov_txn.write_enable {
    //   bins writes = {1};
    //   bins reads  = {0};
    // }

    // Create a coverpoint for bresp to ensure we see all response types

  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    axi_cg = new();
  endfunction

  // TODO 11: Implement the required write() function
  // Hint: virtual function void write(axi_seq_item t);
  // Hint: $cast(cov_txn, t.clone());
  // Hint: axi_cg.sample();

endclass

`endif