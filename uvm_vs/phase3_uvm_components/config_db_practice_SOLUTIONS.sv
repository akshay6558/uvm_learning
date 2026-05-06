// UVM config_db - SOLUTIONS

import uvm_pkg::*;
`include "uvm_macros.svh"

interface my_if(input logic clk);
  logic req;
  logic ack;
endinterface

class my_driver extends uvm_driver;
  `uvm_component_utils(my_driver)

  virtual my_if vif;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 1: Get the virtual interface from config_db
    if (!uvm_config_db#(virtual my_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NOVIF", "Failed to get virtual interface from config_db")
    end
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
    // TODO 2: Set the virtual interface in the config_db
    uvm_config_db#(virtual my_if)::set(null, "uvm_test_top.drv", "vif", intf);

    run_test("my_test");
  end
endmodule
