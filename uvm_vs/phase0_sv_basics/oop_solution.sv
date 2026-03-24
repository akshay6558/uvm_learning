// Phase 0: SystemVerilog OOP Solution

class Transaction;
  rand bit [31:0] addr;
  rand bit [31:0] data;
  rand bit        write_en;

  virtual function void print();
    $display("Transaction - Addr: %0h, Data: %0h, Write En: %0b", addr, data, write_en);
  endfunction
endclass

class ErrorTransaction extends Transaction;
  rand bit inject_error;

  function void print();
    super.print(); // Optional: Calls the parent's print method
    $display("ErrorTransaction - Inject Error: %0b", inject_error);
  endfunction
endclass

module oop_test;
  initial begin
    Transaction t_handle;
    ErrorTransaction err_obj;

    // Instantiate an `ErrorTransaction` object, randomize it
    err_obj = new();
    if (!err_obj.randomize()) begin
      $error("Randomization failed!");
    end

    // Assign to `t_handle` (Polymorphism)
    t_handle = err_obj;

    // Call `t_handle.print()`. Observe which method gets executed.
    // Because print() is virtual in Transaction, this will call ErrorTransaction's print()
    t_handle.print();

    $display("OOP Test Completed");
  end
endmodule
