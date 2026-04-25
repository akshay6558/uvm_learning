// Solution: SystemVerilog OOP

class base_txn;
  rand bit [7:0] addr;
  rand bit [31:0] data;

  virtual function void print();
    $display("Base Txn - Addr: %0h, Data: %0h", addr, data);
  endfunction
endclass

class error_txn extends base_txn;
  rand bit error_flag;

  function void print();
    super.print();
    $display("Error Txn - Error Flag: %0b", error_flag);
  endfunction
endclass

module tb_oop;
  initial begin
    base_txn b_h;
    error_txn e_h = new();

    if (!e_h.randomize()) begin
      $fatal(1, "Randomization failed!");
    end

    b_h = e_h;

    // This will execute the child's (error_txn) print method because
    // the print method in the base class is declared as 'virtual'.
    b_h.print();
  end
endmodule
