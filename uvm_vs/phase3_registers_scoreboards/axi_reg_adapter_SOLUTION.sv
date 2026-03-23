//==============================================================================
// File: axi_reg_adapter_SOLUTION.sv
// Description: SOLUTION for UVM Register Adapter
//==============================================================================

class axi_reg_adapter extends uvm_reg_adapter;
  `uvm_object_utils(axi_reg_adapter)

  function new(string name = "axi_reg_adapter");
    super.new(name);
    // supports_byte_enable = 1;
    // provides_responses = 1;
  endfunction

  //----------------------------------------------------------------------------
  // reg2bus: Converts generic RAL operation to AXI sequence item
  //----------------------------------------------------------------------------
  virtual function uvm_sequence_item reg2bus(const ref uvm_reg_bus_op rw);
    axi_seq_item item = axi_seq_item::type_id::create("item");

    item.addr = rw.addr;

    // For writes, pass the data. For reads, data isn't needed in the request.
    if (rw.kind == UVM_WRITE) begin
      item.write_enable = 1;
      item.data = rw.data; // Note: Ensure your seq_item uses 'data' or 'wdata' appropriately based on phase 1/2
    end else begin
      item.write_enable = 0;
    end

    // Default burst settings for simple register access
    item.burst_length = 1;

    return item;
  endfunction

  //----------------------------------------------------------------------------
  // bus2reg: Converts AXI sequence item to generic RAL operation
  //----------------------------------------------------------------------------
  virtual function void bus2reg(uvm_sequence_item bus_item, ref uvm_reg_bus_op rw);
    axi_seq_item item;

    if (!$cast(item, bus_item)) begin
      `uvm_fatal("NOT_AXI_TYPE", "Provided bus_item is not of the correct type")
      return;
    end

    rw.addr = item.addr;

    if (item.write_enable == 1) begin
      rw.kind = UVM_WRITE;
      // Depending on your actual AXI item structure:
      // rw.data = item.data;

      if (item.bresp == 2'b00 || item.bresp == 2'b01) // OKAY or EXOKAY
        rw.status = UVM_IS_OK;
      else
        rw.status = UVM_NOT_OK;

    end else begin
      rw.kind = UVM_READ;
      rw.data = item.rdata;

      if (item.rresp == 2'b00 || item.rresp == 2'b01)
        rw.status = UVM_IS_OK;
      else
        rw.status = UVM_NOT_OK;
    end

  endfunction

endclass