// SystemVerilog OOP Basics Practice
// Fill in the TODO sections

class base_packet;
  // TODO 1: Declare properties
  // - 32-bit address (addr)
  // - 32-bit data (data)

  // TODO 2: Write a custom constructor
  // It should optionally take an address and data, defaulting to 0

  // TODO 3: Write a virtual function 'display'
  // It should print the class name, address, and data
endclass

// TODO 4: Create a derived class 'extended_packet' that extends 'base_packet'
// - Add a 4-bit 'id' property
// - Write a custom constructor that calls super.new()
// - Override the 'display' function to include 'id'

module test_oop;
  initial begin
    // TODO 5: Instantiate and create objects of both classes
    // TODO 6: Use polymorphism - assign the derived object to a base handle and call display()
  end
endmodule
