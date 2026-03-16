class axi_coverage extends uvm_subscriber #(axi_seq_item);
  `uvm_component_utils(axi_coverage)

  // Declare the current transaction item to be used by the covergroup
  axi_seq_item item;

  // Define a covergroup named axi_cg
  covergroup axi_cg;
    // Create a coverpoint for write_enable to ensure both reads and writes occur
    cp_we: coverpoint item.write_enable {
      bins write_op = {1};
      bins read_op  = {0};
    }

    // Create a coverpoint for addr with 3 explicit bins: low (0-255), mid (256-1023), high (1024-4095)
    cp_addr: coverpoint item.addr {
      bins low  = {[0:255]};
      bins mid  = {[256:1023]};
      bins high = {[1024:4095]};
    }

    // Create a cross coverage point between write_enable and addr
    cross_we_addr: cross cp_we, cp_addr;
  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    // Construct the covergroup
    axi_cg = new();
  endfunction

  // Implementation of the pure virtual write function
  virtual function void write(axi_seq_item t);
    // Store the incoming transaction t into the class member `item`
    item = t;

    // Sample the covergroup
    axi_cg.sample();
  endfunction

endclass
