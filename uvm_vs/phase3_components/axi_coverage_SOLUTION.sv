//==============================================================================
// File: axi_coverage_SOLUTION.sv
// Description: Reference solution for Functional Coverage Component for AXI
//==============================================================================

`ifndef AXI_COVERAGE_SOLUTION_SV
`define AXI_COVERAGE_SOLUTION_SV

class axi_coverage_SOLUTION extends uvm_subscriber#(axi_seq_item);

  //----------------------------------------------------------------------------
  // TODO 1 SOLUTION: Declare the transaction item to sample
  //----------------------------------------------------------------------------
  axi_seq_item cov_tr;

  //----------------------------------------------------------------------------
  // TODO 2 SOLUTION: Define the covergroup
  //----------------------------------------------------------------------------
  covergroup axi_cg;
    // Cover address ranges
    cp_addr: coverpoint cov_tr.addr {
      bins low_range = {[32'h0000_0000:32'h0000_3FFF]};
      bins mid_range = {[32'h0000_4000:32'h0000_7FFF]};
      bins high_range = {[32'h0000_8000:32'h0000_FFFF]};
    }

    // Cover read/write types
    cp_rw: coverpoint cov_tr.write_enable {
      bins read = {0};
      bins write = {1};
    }

    // Cross coverage
    cross_addr_rw: cross cp_addr, cp_rw;
  endgroup

  `uvm_component_utils(axi_coverage_SOLUTION)

  // Constructor
  function new(string name = "axi_coverage_SOLUTION", uvm_component parent = null);
    super.new(name, parent);
    // Instantiate the covergroup
    axi_cg = new();
  endfunction

  //----------------------------------------------------------------------------
  // TODO 3 SOLUTION: Implement the write() method for the subscriber
  //----------------------------------------------------------------------------
  virtual function void write(axi_seq_item t);
    // Cast and sample
    $cast(cov_tr, t.clone());
    axi_cg.sample();
  endfunction

endclass

`endif
