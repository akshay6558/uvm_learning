//==============================================================================
// File: axi_coverage_SOLUTIONS.sv
// Description: AXI Functional Coverage Collector (SOLUTION)
//==============================================================================

class axi_coverage extends uvm_subscriber #(axi_seq_item);

  // Transaction handle to sample from
  axi_seq_item sample_item;

  //----------------------------------------------------------------------------
  // TODO 1: Declare a covergroup
  // Create coverage bins for address range and write_enable
  //----------------------------------------------------------------------------

  covergroup axi_cg;
    option.per_instance = 1;

    cp_we: coverpoint sample_item.write_enable {
      bins read  = {0};
      bins write = {1};
    }

    cp_addr: coverpoint sample_item.addr {
      bins low_addr  = {[32'h0000_0000:32'h0000_00FF]};
      bins mid_addr  = {[32'h0000_0100:32'h0000_F000]};
      bins high_addr = {[32'h0000_F001:32'h0000_FFFF]};
    }

    // Cross coverage
    cr_we_addr: cross cp_we, cp_addr;
  endgroup


  `uvm_component_utils(axi_coverage)

  function new(string name = "axi_coverage", uvm_component parent = null);
    super.new(name, parent);
    // Instantiate the covergroup
    axi_cg = new();
  endfunction

  //----------------------------------------------------------------------------
  // TODO 2: Implement the write() method required by uvm_subscriber
  // The method must accept a transaction of type axi_seq_item
  // Call the covergroup's sample() method here
  //----------------------------------------------------------------------------

  virtual function void write(axi_seq_item t);
    // Store handle so covergroup can access it
    sample_item = t;
    // Sample coverage
    axi_cg.sample();
  endfunction

endclass
