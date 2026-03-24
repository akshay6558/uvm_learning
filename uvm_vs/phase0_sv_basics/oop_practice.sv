// Phase 0: SystemVerilog OOP Practice

// TODO 1: Create a base class called `Transaction`
// - Add random bit properties: addr (32-bit), data (32-bit), write_en (1-bit)
// - Add a virtual method `void print()` to display properties

class Transaction;
  // Your code here
endclass

// TODO 2: Create a derived class called `ErrorTransaction` extending `Transaction`
// - Add a random bit property: inject_error (1-bit)
// - Override the `print()` method to also display `inject_error`

class ErrorTransaction extends Transaction;
  // Your code here
endclass

module oop_test;
  initial begin
    // TODO 3: Declare a handle `t_handle` of type `Transaction`


    // TODO 4: Instantiate an `ErrorTransaction` object, randomize it, and assign to `t_handle`


    // TODO 5: Call `t_handle.print()`. Observe which method gets executed due to polymorphism.


    $display("OOP Test Completed");
  end
endmodule
