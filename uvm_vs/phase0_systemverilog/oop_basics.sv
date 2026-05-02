// Practice: OOP Basics in SystemVerilog
// Follow the TODOs to complete the implementation.

class base_transaction;
  rand bit [31:0] addr;
  rand bit [31:0] data;

  // TODO 1: Create a virtual function named 'print' that displays addr and data.
  // ...

endclass

// TODO 2: Create a class 'extended_transaction' that extends 'base_transaction'
// ...

  // TODO 3: Add a new property 'id' (rand bit [7:0])
  // ...

  // TODO 4: Override the 'print' function to also display the 'id'
  // ...

// endclass

module test_oop;
  initial begin
    base_transaction b_tr;
    // TODO 5: Declare a handle for extended_transaction and allocate memory for it.
    // ...

    // TODO 6: Assign the extended handle to the base handle (Polymorphism)
    // ...

    // TODO 7: Randomize the base handle and call the print function.
    // Observe which print function gets called.
    // ...
  end
endmodule
