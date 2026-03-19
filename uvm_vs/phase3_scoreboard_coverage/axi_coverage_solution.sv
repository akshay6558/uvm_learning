class axi_coverage_solution extends uvm_subscriber #(axi_seq_item);
  `uvm_component_utils(axi_coverage_solution)

  // This will hold the transaction we are currently sampling
  axi_seq_item req;

  // ✅ SOLUTION 5: Define a covergroup named 'axi_cg'
  covergroup axi_cg;
    option.per_instance = 1;

    // ✅ SOLUTION 6: Define a coverpoint for write_enable
    cp_we: coverpoint req.write_enable {
      bins read  = {0};
      bins write = {1};
    }

    // ✅ SOLUTION 7: Define a coverpoint for burst_len
    cp_burst: coverpoint req.burst_len {
      bins single = {1};
      bins short  = {[2:4]};
      bins medium = {[5:8]};
      bins long   = {[9:16]};
    }

    // ✅ SOLUTION 8: Create cross coverage for write_enable and burst_len
    cr_we_burst: cross cp_we, cp_burst;

  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    // Instantiate the covergroup
    axi_cg = new();
  endfunction

  // The 'write' function is implemented to receive transactions from the monitor via analysis export
  virtual function void write(axi_seq_item t);
    // Copy the transaction and trigger the sample
    req = t;
    axi_cg.sample();
  endfunction
endclass
