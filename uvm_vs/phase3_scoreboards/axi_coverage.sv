`ifndef AXI_COVERAGE_SV
`define AXI_COVERAGE_SV

// uvm_subscriber is a base class that already contains a uvm_analysis_imp
// named 'analysis_export' and requires us to implement a write() function.
class axi_coverage extends uvm_subscriber #(axi_seq_item);
  `uvm_component_utils(axi_coverage)

  // This holds the current item being sampled
  axi_seq_item current_item;

  // Define the functional coverage group
  covergroup axi_cg;
    // We want to ensure we test both read and write operations
    cp_we: coverpoint current_item.write_enable {
      bins write = {1};
      bins read  = {0};
    }

    // TODO 1: Create a coverpoint for 'burst_len' named 'cp_burst'.
    // Define the following bins:
    // - 'single': value 1
    // - 'short': values 2 through 4
    // - 'long': values 5 through 16


    // TODO 2: Create a cross coverage point named 'cross_we_burst'.
    // It should cross 'cp_we' and 'cp_burst' to ensure we see all burst lengths
    // for BOTH read and write operations.

  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    // TODO 3: Instantiate the covergroup 'axi_cg'.

  endfunction

  // This function is required by uvm_subscriber
  virtual function void write(axi_seq_item t);
    current_item = t;
    // Trigger the coverage collection sampling
    axi_cg.sample();
  endfunction

endclass

`endif
