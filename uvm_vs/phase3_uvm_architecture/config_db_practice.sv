// Practice: uvm_config_db
import uvm_pkg::*;
`include "uvm_macros.svh"

// Dummy interface
interface my_if();
  logic clk;
endinterface

class my_driver extends uvm_driver;
  `uvm_component_utils(my_driver)
  virtual my_if vif;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 1: Get the virtual interface from the uvm_config_db.
    // The field name is "vif".
    // If it fails, trigger a `uvm_fatal with message "No VIF found".

  endfunction
endclass

class my_test extends uvm_test;
  `uvm_component_utils(my_test)
  my_driver drv;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    drv = my_driver::type_id::create("drv", this);
  endfunction
endclass

module tb_top;
  my_if tb_if();

  initial begin
    // TODO 2: Set the virtual interface in the uvm_config_db.
    // Target it to "uvm_test_top.drv" or "*".
    // The field name must be "vif".


    run_test("my_test");
  end
endmodule
