`ifndef AXI_COVERAGE_SOLUTION_SV
`define AXI_COVERAGE_SOLUTION_SV

// AXI Coverage Collector
class axi_coverage_solution extends uvm_subscriber #(axi_seq_item);
  `uvm_component_utils(axi_coverage_solution)

  // Local variable to hold the transaction for sampling
  axi_seq_item m_item;

  // Covergroup declaration
  // TODO 1: Declare a covergroup named cg_axi_basic
  covergroup cg_axi_basic;
    // Cover transaction type (read vs write)
    // TODO 2: Create a coverpoint for m_item.write_enable
    // Name it cp_type
    // Define two bins: 'write' for 1, and 'read' for 0
    cp_type: coverpoint m_item.write_enable {
      bins write = {1};
      bins read  = {0};
    }

    // Cover burst length (len field)
    // TODO 3: Create a coverpoint for m_item.len
    // Name it cp_length
    // Define the following bins:
    // 'single'      for length 0
    // 'short_burst' for lengths 1 through 3
    // 'long_burst'  for lengths 4 through 14
    // 'max_burst'   for length 15
    cp_length: coverpoint m_item.len {
      bins single = {0};
      bins short_burst = {[1:3]};
      bins long_burst  = {[4:14]};
      bins max_burst   = {15};
    }

    // Cross coverage
    // TODO 4: Create a cross coverage between cp_type and cp_length
    // Name it cx_type_len
    cx_type_len: cross cp_type, cp_length;
  endgroup

  // Constructor
  function new(string name, uvm_component parent);
    super.new(name, parent);
    // TODO 5: Instantiate the covergroup
    // Note: the covergroup is not a uvm_component, just use new()
    cg_axi_basic = new();
  endfunction

  // Write function (Implementation of uvm_subscriber)
  // This is called automatically when the monitor broadcasts a transaction
  function void write(axi_seq_item t);
    // TODO 6: Assign the incoming transaction 't' to the local 'm_item'
    m_item = t;

    // TODO 7: Sample the covergroup
    cg_axi_basic.sample();
  endfunction

endclass

`endif
