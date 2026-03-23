//==============================================================================
// File: axi_reg_block_SOLUTION.sv
// Description: SOLUTION for UVM Register Block Model
//==============================================================================

class ctrl_reg extends uvm_reg;
  `uvm_object_utils(ctrl_reg)

  // TODO 1: Declare uvm_reg_field objects for ENABLE and RESET
  rand uvm_reg_field enable;
  rand uvm_reg_field reset_f;

  function new(string name = "ctrl_reg");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

  virtual function void build();
    // TODO 2: Create the register fields
    enable = uvm_reg_field::type_id::create("enable");
    reset_f = uvm_reg_field::type_id::create("reset_f");

    // TODO 3: Configure the register fields
    enable.configure(this, 1, 0, "RW", 0, 1'b0, 1, 1, 0);
    reset_f.configure(this, 1, 1, "W1C", 0, 1'b0, 1, 1, 0);
  endfunction
endclass

class status_reg extends uvm_reg;
  `uvm_object_utils(status_reg)

  rand uvm_reg_field ready;
  rand uvm_reg_field error;

  function new(string name = "status_reg");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

  virtual function void build();
    ready = uvm_reg_field::type_id::create("ready");
    error = uvm_reg_field::type_id::create("error");

    ready.configure(this, 1, 0, "RO", 1, 1'b1, 1, 0, 0);
    error.configure(this, 1, 1, "RO", 1, 1'b0, 1, 0, 0);
  endfunction
endclass

class axi_reg_block extends uvm_reg_block;
  `uvm_object_utils(axi_reg_block)

  // TODO 4: Declare handles for the registers defined above
  rand ctrl_reg ctrl;
  rand status_reg status;

  function new(string name = "axi_reg_block");
    super.new(name, UVM_NO_COVERAGE);
  endfunction

  virtual function void build();
    // TODO 5: Create the default map
    default_map = create_map("default_map", 'h0, 4, UVM_LITTLE_ENDIAN, 0);

    // TODO 6: Create the registers
    ctrl = ctrl_reg::type_id::create("ctrl");
    status = status_reg::type_id::create("status");

    // TODO 7: Configure and build the registers
    ctrl.configure(this, null, "");
    ctrl.build();

    status.configure(this, null, "");
    status.build();

    // TODO 8: Add the registers to the default map
    default_map.add_reg(ctrl, 'h00, "RW");
    default_map.add_reg(status, 'h04, "RO");

    lock_model();
  endfunction
endclass