class axi_coverage extends uvm_subscriber #(axi_seq_item);
  `uvm_component_utils(axi_coverage)

  // This will hold the transaction we are currently sampling
  axi_seq_item req;

  // TODO 5: Define a covergroup named 'axi_cg'
  // Remember to set option.per_instance = 1
  covergroup axi_cg;
    // ...

    // TODO 6: Define a coverpoint for write_enable
    // HINT: Create two bins, one for read (0) and one for write (1)


    // TODO 7: Define a coverpoint for burst_len
    // HINT: Create bins for length 1, 2-4, 5-8, 9-16


    // TODO 8: Create cross coverage for write_enable and burst_len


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
