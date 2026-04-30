// SOLUTION 1: Extend from uvm_subscriber with the transaction type
class axi_subscriber extends uvm_subscriber #(axi_seq_item);
  `uvm_component_utils(axi_subscriber)

  axi_seq_item tr; // Store transaction for coverage

  // Define coverage group
  covergroup cg_axi;
    // SOLUTION 2: Add coverpoints for address and write_enable
    cp_addr: coverpoint tr.addr {
      bins low    = {[0:15]};
      bins medium = {[16:240]};
      bins high   = {[241:255]};
    }
    cp_we: coverpoint tr.write_enable;
  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    cg_axi = new();
  endfunction

  // SOLUTION 3: Implement the write method
  virtual function void write(axi_seq_item t);
    `uvm_info(get_type_name(), "Subscriber received transaction, sampling coverage", UVM_HIGH)
    tr = t;
    cg_axi.sample();
  endfunction

endclass
