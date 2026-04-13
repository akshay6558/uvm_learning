// ==============================================================================
// SystemVerilog OOP Practice
// ==============================================================================

// TODO 1: Define a base class called 'transaction'
// - Give it two logic [31:0] properties: addr and data
// - Add a virtual function void display() that prints addr and data

class transaction;
  // Your code here
endclass

// TODO 2: Define a derived class 'extended_transaction' that extends 'transaction'
// - Add a logic [3:0] property: id
// - Override the display() function to print id, addr, and data
// - Call the super.display() if appropriate

class extended_transaction extends transaction;
  // Your code here
endclass

module test_oop;
  initial begin
    // TODO 3: Instantiate both classes, assign values, and call their display methods
    // Demonstrate polymorphism by assigning the extended class handle to the base class handle
    // and calling display().

    // Your code here
  end
endmodule
