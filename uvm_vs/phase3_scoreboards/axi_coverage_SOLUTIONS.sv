`ifndef AXI_COVERAGE_SV
`define AXI_COVERAGE_SV

class axi_coverage extends uvm_subscriber #(axi_seq_item);
  `uvm_component_utils(axi_coverage)

  axi_seq_item current_item;

  covergroup axi_cg;
    cp_we: coverpoint current_item.write_enable {
      bins write = {1};
      bins read  = {0};
    }

    // SOLUTION 1
    cp_burst: coverpoint current_item.burst_len {
      bins single = {1};
      bins short  = {[2:4]};
      bins long   = {[5:16]};
    }

    // SOLUTION 2
    cross_we_burst: cross cp_we, cp_burst;
  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    // SOLUTION 3
    axi_cg = new();
  endfunction

  virtual function void write(axi_seq_item t);
    current_item = t;
    axi_cg.sample();
  endfunction

endclass

`endif
