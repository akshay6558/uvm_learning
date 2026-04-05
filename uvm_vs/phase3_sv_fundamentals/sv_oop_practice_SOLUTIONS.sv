// Practice: SystemVerilog OOP Fundamentals - SOLUTIONS
// Goal: Implement inheritance and polymorphism for AXI transactions

// 1. Base Class Definition
class base_transaction;
  rand bit [31:0] addr;

  // TODO 1: Declare a virtual function 'display' that prints the address
  virtual function void display();
    $display("Base Tx: Addr = %0h", addr);
  endfunction

endclass

// 2. Derived Class Definition
// TODO 2: Create a class 'axi_write_tx' that extends 'base_transaction'
class axi_write_tx extends base_transaction;

  rand bit [31:0] data;

  // TODO 3: Override the 'display' function to print both addr and data
  virtual function void display();
    $display("Write Tx: Addr = %0h, Data = %0h", addr, data);
  endfunction

endclass

// 3. Test Module
module test_oop;
  initial begin
    base_transaction base_tx;
    axi_write_tx write_tx;

    // TODO 4: Instantiate 'write_tx' using new()
    write_tx = new();

    // TODO 5: Randomize 'write_tx'
    if (!write_tx.randomize()) $error("Randomization failed");

    // TODO 6: Demonstrate Polymorphism
    // Assign the write_tx handle to the base_tx handle
    // Then call base_tx.display()
    base_tx = write_tx; // Handle assignment (Parent points to Child)

    // Because display() is virtual, this will call the Child's version
    // printing BOTH address and data!
    base_tx.display();
  end
endmodule
