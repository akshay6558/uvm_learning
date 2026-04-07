// SystemVerilog OOP Practice File
// Complete the TODOs to practice class creation, inheritance, and copy/clone methods.

module sv_oop_practice;

  // ---------------------------------------------------------
  // Base Class: Transaction
  // ---------------------------------------------------------
  class transaction;
    rand bit [31:0] addr;
    rand bit [31:0] data;
    bit write_en;

    // TODO 1: Create a custom constructor (new) that initializes write_en to 1

    // TODO 2: Write a copy() method that performs a deep copy and returns a transaction handle
    // function transaction copy();
    //   ...
    // endfunction

    // TODO 3: Write a clone() method that creates a new object and calls copy()
    // virtual function transaction clone();
    //   ...
    // endfunction

    // TODO 4: Write a print() method to display addr, data, and write_en
    // virtual function void print();
    //   ...
    // endfunction

  endclass

  // ---------------------------------------------------------
  // Derived Class: error_transaction
  // ---------------------------------------------------------
  // TODO 5: Extend 'transaction' to create 'error_transaction'
  // class error_transaction extends ...

    // TODO 6: Add a new rand bit property 'error_inject'

    // TODO 7: Override the print() method to also display 'error_inject'

    // TODO 8: Override copy() and clone() methods for the derived class

  // endclass


  // ---------------------------------------------------------
  // Test Block
  // ---------------------------------------------------------
  initial begin
    // TODO 9: Declare handles for transaction and error_transaction

    // TODO 10: Create an object of error_transaction, randomize it, and print it

    // TODO 11: Use clone() to create a copy of the error_transaction object into a new handle

    // TODO 12: Modify the cloned object and print both to verify they are separate objects (deep copy)

  end

endmodule
