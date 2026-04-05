// Practice: SystemVerilog OOP Fundamentals
// Goal: Implement inheritance and polymorphism for AXI transactions

// 1. Base Class Definition
class base_transaction;
  rand bit [31:0] addr;

  // TODO 1: Declare a virtual function 'display' that prints the address
  // Your code here:

endclass

// 2. Derived Class Definition
// TODO 2: Create a class 'axi_write_tx' that extends 'base_transaction'
// Your code here:
class axi_write_tx; // Fix this line to extend base_transaction

  rand bit [31:0] data;

  // TODO 3: Override the 'display' function to print both addr and data
  // Your code here:

endclass

// 3. Test Module
module test_oop;
  initial begin
    base_transaction base_tx;
    axi_write_tx write_tx;

    // TODO 4: Instantiate 'write_tx' using new()
    // Your code here:


    // TODO 5: Randomize 'write_tx'
    // Your code here:


    // TODO 6: Demonstrate Polymorphism
    // Assign the write_tx handle to the base_tx handle
    // Then call base_tx.display()
    // Your code here:

  end
endmodule
