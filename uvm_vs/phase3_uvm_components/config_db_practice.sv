// UVM config_db Practice

import uvm_pkg::*;
`include "uvm_macros.svh"

interface my_if(input logic clk);
  logic req;
  logic ack;
endinterface

class my_driver extends uvm_driver;
  `uvm_component_utils(my_driver)

  // Declare virtual interface handle
  virtual my_if vif;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 1: Use uvm_config_db to get the virtual interface handle 'vif' from the database
    // If it fails, raise a fatal error.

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

module top;
  logic clk = 0;
  always #5 clk = ~clk;

  my_if intf(clk);

  initial begin
    // TODO 2: Use uvm_config_db to set the virtual interface handle 'intf' into the database
    // Target it specifically for "uvm_test_top.drv.vif"

    run_test("my_test");
  end
endmodule
