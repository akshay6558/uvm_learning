class axi_coverage extends uvm_subscriber #(axi_seq_item);
  `uvm_component_utils(axi_coverage)

  // Transaction object for coverage sampling
  axi_seq_item cov_tr;

  // Covergroup definition
  covergroup axi_cg;
    option.per_instance = 1;

    // TODO 1: Define a coverpoint for the address 'cov_tr.addr'
    // cp_addr: coverpoint cov_tr.addr {
    //   bins low  = {[0:1023]};
    //   bins high = {[1024:$]};
    // }

    // TODO 2: Define a coverpoint for write_enable 'cov_tr.write_enable'
    // cp_we: coverpoint cov_tr.write_enable {
    //   bins read  = {0};
    //   bins write = {1};
    // }

    // TODO 3: Define cross coverage between address and write_enable
    // cross_addr_we: cross cp_addr, cp_we;

  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    axi_cg = new(); // Instantiate covergroup
  endfunction

  // Implementation of the required write function for uvm_subscriber
  virtual function void write(axi_seq_item t);
    // TODO 4: Assign the received transaction 't' to 'cov_tr'
    // cov_tr = t;

    // TODO 5: Call the sample() method on the covergroup
    // axi_cg.sample();
  endfunction

endclass
