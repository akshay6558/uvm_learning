// Practice: SystemVerilog OOP Basics - SOLUTIONS

class BasePacket;
  bit [31:0] addr;
  bit [31:0] data;

  virtual function void print();
    $display("BasePacket: Addr=%0h, Data=%0h", addr, data);
  endfunction

endclass

class ErrorPacket extends BasePacket;
  bit error_flag;

  function void print();
    $display("ErrorPacket: Addr=%0h, Data=%0h, Error=%0b", addr, data, error_flag);
  endfunction
endclass


module test_oop;
  initial begin
    BasePacket base_h;
    ErrorPacket err_h;

    err_h = new();
    err_h.addr = 32'hAA;
    err_h.data = 32'hBB;
    err_h.error_flag = 1;

    base_h = err_h; // Polymorphism

    base_h.print(); // Will call ErrorPacket's print()
  end
endmodule
