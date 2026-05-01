// SystemVerilog OOP Basics Practice
// Instructions: Fill in the TODO sections to create a valid SV class hierarchy.

// Base Class
class packet;
  rand bit [31:0] addr;
  rand bit [31:0] data;

  // TODO 1: Add a constructor that initializes addr and data to 0


  // TODO 2: Create a virtual function void display()
  // It should print the class type (packet), addr, and data


endclass

// Derived Class
// TODO 3: Create an error_packet class that extends packet
// It should add a rand bit error_flag
// Override the display() function to print the error_flag as well


// Test Module
module test;
  packet p;
  // TODO 4: Declare an error_packet handle 'ep'

  initial begin
    // TODO 5: Create objects for both p and ep

    // TODO 6: Randomize both objects

    // TODO 7: Call display() on both objects

    // Polymorphism test
    // TODO 8: Assign ep to p, then call p.display()
    // Observe which display function is called!
  end
endmodule