// Phase 0: SystemVerilog OOPs Practice (SOLUTION)
// Goal: Understand Classes, Inheritance, and Polymorphism

// 1. Define a Base Class called "transaction"
class transaction;
  // TODO 1: Add a random 32-bit address variable 'addr'
  rand bit [31:0] addr;

  // TODO 2: Add a random 32-bit data variable 'data'
  rand bit [31:0] data;

  // TODO 3: Create a virtual function void print()
  // that displays the address and data values using $display
  virtual function void print();
    $display("Transaction - Addr: %0h, Data: %0h", addr, data);
  endfunction

endclass

// 2. Define a Derived Class called "axi_transaction" that extends "transaction"
class axi_transaction extends transaction;

  // TODO 4: Add a random 4-bit 'id' variable
  rand bit [3:0] id;

  // TODO 5: Override the print() function.
  // Have it call super.print() first, then display the 'id'
  virtual function void print();
    super.print();
    $display("AXI Transaction - ID: %0h", id);
  endfunction

endclass

// 3. Test Module to execute the classes
module test_oops;

  // Base class handle
  transaction base_tr;

  // Derived class handle
  axi_transaction axi_tr;

  initial begin
    // TODO 6: Instantiate the axi_tr object
    axi_tr = new();

    // TODO 7: Randomize the axi_tr object. Check for success (assert).
    if (!axi_tr.randomize()) begin
      $error("Randomization failed!");
    end

    // TODO 8: Assign the axi_tr handle to the base_tr handle (Polymorphism)
    base_tr = axi_tr;

    // TODO 9: Call base_tr.print(). Which print function executes? Why?
    // Add your answer as a comment below this line.
    base_tr.print();
    // Answer: The `axi_transaction` print() function executes.
    // Why: Because `print()` is declared `virtual` in the base class.
    // The simulator looks at the ACTUAL object type in memory (axi_transaction),
    // not just the handle type (transaction) when executing virtual methods.

  end
endmodule
