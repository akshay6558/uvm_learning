// Practice: SystemVerilog OOP

class base_txn;
  rand bit [7:0] addr;
  rand bit [31:0] data;

  // TODO 1: Create a virtual function called 'print'
  // that displays the addr and data using $display.

endclass

// TODO 2: Create a class called 'error_txn' that extends 'base_txn'.

  // TODO 3: Add a new random bit variable called 'error_flag'.

  // TODO 4: Override the 'print' function.
  // First, call the parent's print function using 'super'.
  // Then, display the 'error_flag'.

// endclass

module tb_oop;
  initial begin
    // TODO 5: Declare a handle of type 'base_txn' called 'b_h'.

    // TODO 6: Declare a handle of type 'error_txn' called 'e_h', and instantiate it using 'new()'.

    // TODO 7: Randomize 'e_h'. If randomization fails, print a fatal error.

    // TODO 8: Assign 'e_h' to 'b_h' (Polymorphism).

    // TODO 9: Call the 'print()' function using the 'b_h' handle.
    // Question: Which print function is executed, and why?

  end
endmodule
