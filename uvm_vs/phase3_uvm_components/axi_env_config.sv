class axi_env_config extends uvm_object;
  `uvm_object_utils(axi_env_config)

  // TODO 1: Declare a variable for the active/passive state
  // Hint: type is uvm_active_passive_enum. Call it 'is_active'.
  // Default it to UVM_ACTIVE.


  // TODO 2: Declare variables for configuration, e.g.,
  // int num_masters = 1;
  // int num_slaves = 1;


  // TODO 3: Declare a virtual interface handle inside the config object
  // virtual axi_if vif;


  function new(string name = "axi_env_config");
    super.new(name);
  endfunction

endclass
