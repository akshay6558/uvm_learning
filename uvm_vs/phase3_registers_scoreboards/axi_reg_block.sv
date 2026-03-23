//==============================================================================
// File: axi_reg_block.sv
// Description: UVM Register Block Model for AXI memory mapped registers
// Author: [Your Name]
// Date: Current Day
//==============================================================================

//------------------------------------------------------------------------------
// Register Definition: Control Register
// Address Offset: 0x00
// Fields:
//   [0]: ENABLE (RW) - Enables the block
//   [1]: RESET  (W1C) - Soft reset (Write 1 to clear)
//   [31:2]: RESERVED (RO)
//------------------------------------------------------------------------------
class ctrl_reg extends uvm_reg;
  `uvm_object_utils(ctrl_reg)

  // TODO 1: Declare uvm_reg_field objects for ENABLE and RESET
  // Hint: rand uvm_reg_field enable;

  function new(string name = "ctrl_reg");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

  virtual function void build();
    // TODO 2: Create the register fields
    // Hint: enable = uvm_reg_field::type_id::create("enable");


    // TODO 3: Configure the register fields
    // Hint: enable.configure(this, 1, 0, "RW", 0, 1'b0, 1, 1, 0);
    // Parameters: parent, size, lsb_pos, access, volatile, reset, has_reset, is_rand, individually_accessible

  endfunction
endclass

//------------------------------------------------------------------------------
// Register Definition: Status Register
// Address Offset: 0x04
// Fields:
//   [0]: READY (RO) - Block is ready
//   [1]: ERROR (RO) - Error occurred
//   [31:2]: RESERVED (RO)
//------------------------------------------------------------------------------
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

//------------------------------------------------------------------------------
// Register Block Definition
// Contains the registers and the memory map
//------------------------------------------------------------------------------
class axi_reg_block extends uvm_reg_block;
  `uvm_object_utils(axi_reg_block)

  // TODO 4: Declare handles for the registers defined above
  // Hint: rand ctrl_reg ctrl;

  function new(string name = "axi_reg_block");
    super.new(name, UVM_NO_COVERAGE);
  endfunction

  virtual function void build();
    // TODO 5: Create the default map
    // Hint: default_map = create_map("default_map", 'h0, 4, UVM_LITTLE_ENDIAN, 0);
    // Parameters: name, base_addr, n_bytes (bus width), endian, byte_addressing

    // TODO 6: Create the registers
    // Hint: ctrl = ctrl_reg::type_id::create("ctrl");


    // TODO 7: Configure and build the registers
    // Hint: ctrl.configure(this, null, "");
    //       ctrl.build();


    // TODO 8: Add the registers to the default map
    // Hint: default_map.add_reg(ctrl, 'h00, "RW");
    // Parameters: reg, offset, rights


    lock_model(); // Required: locks the structural definition
  endfunction
endclass
