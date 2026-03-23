// Phase 0: SystemVerilog OOPs Practice
// Goal: Understand Classes, Inheritance, and Polymorphism

// 1. Define a Base Class called "transaction"
class transaction;
  // TODO 1: Add a random 32-bit address variable 'addr'

  // TODO 2: Add a random 32-bit data variable 'data'


  // TODO 3: Create a virtual function void print()
  // that displays the address and data values using $display


endclass

// 2. Define a Derived Class called "axi_transaction" that extends "transaction"
class axi_transaction extends transaction;

  // TODO 4: Add a random 4-bit 'id' variable


  // TODO 5: Override the print() function.
  // Have it call super.print() first, then display the 'id'


endclass

// 3. Test Module to execute the classes
module test_oops;

  // Base class handle
  transaction base_tr;

  // Derived class handle
  axi_transaction axi_tr;

  initial begin
    // TODO 6: Instantiate the axi_tr object


    // TODO 7: Randomize the axi_tr object. Check for success (assert).


    // TODO 8: Assign the axi_tr handle to the base_tr handle (Polymorphism)


    // TODO 9: Call base_tr.print(). Which print function executes? Why?
    // Add your answer as a comment below this line.

  end
endmodule
