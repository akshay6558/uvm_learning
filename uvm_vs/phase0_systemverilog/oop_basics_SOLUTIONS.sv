// SOLUTION: OOP Basics in SystemVerilog

class base_transaction;
  rand bit [31:0] addr;
  rand bit [31:0] data;

  virtual function void print();
    $display("Base: addr = %0h, data = %0h", addr, data);
  endfunction
endclass

class extended_transaction extends base_transaction;
  rand bit [7:0] id;

  virtual function void print();
    $display("Extended: id = %0d, addr = %0h, data = %0h", id, addr, data);
  endfunction
endclass

module test_oop;
  initial begin
    base_transaction b_tr;
    extended_transaction e_tr;

    e_tr = new();

    // Polymorphism: Base handle points to extended object
    b_tr = e_tr;

    if (b_tr.randomize()) begin
      // Calls the extended class print() because of virtual method resolution
      b_tr.print();
    end else begin
      $error("Randomization failed");
    end
  end
endmodule
