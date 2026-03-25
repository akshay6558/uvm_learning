`ifndef AXI_COVERAGE_SOLUTION_SV
`define AXI_COVERAGE_SOLUTION_SV

// SOLUTION 9: Inherit from uvm_subscriber typed with axi_seq_item
class axi_coverage_solution extends uvm_subscriber #(axi_seq_item);
  `uvm_component_utils(axi_coverage_solution)

  axi_seq_item cov_txn;

  // SystemVerilog Covergroup
  covergroup axi_cg;
    option.per_instance = 1;

    // SOLUTION 10: Create coverpoints
    cp_write: coverpoint cov_txn.write_enable {
      bins writes = {1};
      bins reads  = {0};
    }

    // Coverpoint for bresp to ensure we see all response types
    cp_bresp: coverpoint cov_txn.bresp {
      bins okay   = {2'b00};
      bins exokay = {2'b01};
      bins slverr = {2'b10};
      bins decerr = {2'b11};
    }

    // Cross coverage: did we see all responses for both reads and writes?
    // Note: AXI usually has rresp for reads, but assuming bresp models both for simplicity here
    cross_rw_resp: cross cp_write, cp_bresp;

  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    axi_cg = new();
  endfunction

  // SOLUTION 11: Implement the required write() function
  virtual function void write(axi_seq_item t);
    if (!$cast(cov_txn, t.clone())) begin
      `uvm_error("COV_CAST", "Failed to cast transaction in coverage write()")
      return;
    end

    // Trigger sampling
    axi_cg.sample();
    `uvm_info("COV", $sformatf("Sampled Coverage: WE=%0b Resp=%0b", cov_txn.write_enable, cov_txn.bresp), UVM_HIGH)
  endfunction

endclass

`endif