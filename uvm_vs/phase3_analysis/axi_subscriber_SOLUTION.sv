`ifndef AXI_SUBSCRIBER_SOLUTION_SV
`define AXI_SUBSCRIBER_SOLUTION_SV

class axi_subscriber extends uvm_subscriber #(axi_seq_item);
  `uvm_component_utils(axi_subscriber)

  // A local instance to hold the current transaction
  axi_seq_item item;

  // Define a covergroup
  covergroup cg_axi;
    // Coverpoints on the transaction fields
    cp_addr: coverpoint item.addr {
      bins low_addrs   = {[32'h0 : 32'h0FFF]};
      bins mid_addrs   = {[32'h1000 : 32'hFFFF]};
      bins high_addrs  = {[32'h10000 : 32'hFFFFFFFF]};
    }
    cp_we: coverpoint item.write_enable {
      bins write = {1};
      bins read  = {0};
    }

    // Cross coverage
    cross cp_addr, cp_we;
  endgroup

  function new(string name = "axi_subscriber", uvm_component parent = null);
    super.new(name, parent);
    // Instantiate the covergroup
    cg_axi = new();
  endfunction

  // The subscriber must implement the `write()` function
  // TODO 1: Implement the virtual 'write' function that takes an 'axi_seq_item' argument 't'
  virtual function void write(axi_seq_item t);

    // TODO 2: Assign 't' to the local 'item'
    item = t;

    // TODO 3: Sample the covergroup 'cg_axi'
    cg_axi.sample();

    `uvm_info("SUB", $sformatf("Coverage sampled for ADDR=0x%0h", item.addr), UVM_HIGH)
  endfunction

endclass

`endif
