// Solution: uvm_config_db
import uvm_pkg::*;
`include "uvm_macros.svh"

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

    if (!uvm_config_db#(virtual my_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NOVIF", "No VIF found in config_db!")
    end else begin
      `uvm_info("VIF", "Successfully retrieved VIF!", UVM_LOW)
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

module tb_top;
  my_if tb_if();

  initial begin
    uvm_config_db#(virtual my_if)::set(null, "*", "vif", tb_if);

    run_test("my_test");
  end
endmodule
