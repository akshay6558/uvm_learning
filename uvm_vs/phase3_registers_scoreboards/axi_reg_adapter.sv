//==============================================================================
// File: axi_reg_adapter.sv
// Description: UVM Register Adapter for AXI transactions
// Author: [Your Name]
// Date: Current Day
//==============================================================================

class axi_reg_adapter extends uvm_reg_adapter;
  `uvm_object_utils(axi_reg_adapter)

  function new(string name = "axi_reg_adapter");
    super.new(name);
    // supports_byte_enable = 1; // Uncomment if your protocol/agent supports it
    // provides_responses = 1;   // Uncomment if the sequence provides responses
  endfunction

  //----------------------------------------------------------------------------
  // TODO 1: Implement reg2bus
  // This function converts a uvm_reg_bus_op (generic register operation)
  // into an axi_seq_item (your specific bus transaction).
  //----------------------------------------------------------------------------
  virtual function uvm_sequence_item reg2bus(const ref uvm_reg_bus_op rw);
    axi_seq_item item = axi_seq_item::type_id::create("item");

    // Map rw.addr to item.addr
    // Map rw.data to item.data
    // Map rw.kind (UVM_READ / UVM_WRITE) to item.write_enable

    // YOUR CODE HERE


    return item;
  endfunction

  //----------------------------------------------------------------------------
  // TODO 2: Implement bus2reg
  // This function converts an axi_seq_item (from the monitor)
  // back into a uvm_reg_bus_op (for the scoreboard/predictor to update the RAL).
  //----------------------------------------------------------------------------
  virtual function void bus2reg(uvm_sequence_item bus_item, ref uvm_reg_bus_op rw);
    axi_seq_item item;

    // Cast the generic uvm_sequence_item to axi_seq_item
    if (!$cast(item, bus_item)) begin
      `uvm_fatal("NOT_AXI_TYPE", "Provided bus_item is not of the correct type")
      return;
    end

    // Map item.addr to rw.addr
    // Map item.write_enable to rw.kind (UVM_WRITE/UVM_READ)
    // If it's a read, map item.rdata to rw.data. If write, map item.wdata (or data)
    // Map item.bresp/rresp to rw.status (UVM_IS_OK/UVM_NOT_OK)

    // YOUR CODE HERE

  endfunction

endclass