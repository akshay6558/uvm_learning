// TODO 1: Extend from uvm_subscriber with the transaction type
// Hint: class axi_subscriber extends uvm_subscriber #(axi_seq_item);
class axi_subscriber ;
  // `uvm_component_utils(axi_subscriber)

  // Define coverage group
  covergroup cg_axi;
    // TODO 2: Add coverpoints for address and write_enable

  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    cg_axi = new();
  endfunction

  // TODO 3: Implement the write method
  // Remember: uvm_subscriber already has 'analysis_export'
  // Sample the coverage group inside write()

endclass
