class axi_coverage extends uvm_subscriber #(axi_seq_item);
  `uvm_component_utils(axi_coverage)

  // Declare the current transaction item to be used by the covergroup
  axi_seq_item item;

  // TODO 1: Define a covergroup named axi_cg
  // HINT: covergroup axi_cg; ... endgroup

    // Inside the covergroup:
    // TODO 2: Create a coverpoint for write_enable to ensure both reads and writes occur
    // HINT: cp_we: coverpoint item.write_enable;

    // TODO 3: Create a coverpoint for addr with 3 explicit bins: low (0-255), mid (256-1023), high (1024-4095)
    // HINT: cp_addr: coverpoint item.addr { bins ... }

    // TODO 4: Create a cross coverage point between write_enable and addr
    // HINT: cross_we_addr: cross cp_we, cp_addr;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    // TODO 5: Construct the covergroup
    // HINT: axi_cg = new();
  endfunction

  // Implementation of the pure virtual write function
  virtual function void write(axi_seq_item t);
    // TODO 6: Store the incoming transaction t into the class member `item`

    // TODO 7: Sample the covergroup
    // HINT: axi_cg.sample();
  endfunction

endclass
