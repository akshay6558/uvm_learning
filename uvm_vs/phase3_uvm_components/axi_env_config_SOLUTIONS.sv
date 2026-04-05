class axi_env_config extends uvm_object;
  `uvm_object_utils(axi_env_config)

  // SOLUTION 1: Declare a variable for the active/passive state
  uvm_active_passive_enum is_active = UVM_ACTIVE;

  // SOLUTION 2: Declare variables for configuration
  int num_masters = 1;
  int num_slaves  = 1;

  // SOLUTION 3: Declare a virtual interface handle inside the config object
  virtual axi_if vif;

  function new(string name = "axi_env_config");
    super.new(name);
  endfunction

endclass
