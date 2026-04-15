// Practice File: SV OOP Basics
// Objective: Master class creation, instantiation, inheritance, and polymorphism.

module tb_oop_basics;

  // ---------------------------------------------------------
  // TODO 1: Create a base class named 'Transaction'
  // - Add a 32-bit integer property named 'address'
  // - Add a virtual function named 'display' that prints the address
  // ---------------------------------------------------------

  // ---------------------------------------------------------
  // TODO 2: Create a derived class named 'WriteTransaction' extending 'Transaction'
  // - Add a 32-bit integer property named 'data'
  // - Override the 'display' function to print both address and data
  // ---------------------------------------------------------

  initial begin
    // ---------------------------------------------------------
    // TODO 3: Polymorphism Practice
    // - Declare a handle for the base class 'Transaction'
    // - Instantiate a 'WriteTransaction' object and assign it to the base handle
    // - Assign some values to the properties
    // - Call the 'display' function using the base handle to demonstrate polymorphism
    // ---------------------------------------------------------

  end

endmodule
