// SystemVerilog OOP Practice

// Base class representing a generic packet
class packet;
  rand bit [31:0] addr;
  rand bit [31:0] data;

  // TODO 1: Add a constraint to keep 'addr' between 32'h1000 and 32'h2000


  // TODO 2: Create a virtual function 'print' that displays addr and data

endclass

// TODO 3: Create an extended class 'err_packet' that inherits from 'packet'
// - Add a new bit called 'err_flag'
// - Override the 'print' function to also display 'err_flag'
// - Use 'super.print()' to reuse the base class print functionality



module test_oop;
  initial begin
    // TODO 4: Instantiate both 'packet' and 'err_packet' classes
    // - Randomize both
    // - Call their print() methods to demonstrate polymorphism

  end
endmodule
