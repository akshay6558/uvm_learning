// ============================================================================
// SystemVerilog OOP Practice
// ============================================================================
// Objective: Understand Classes, Inheritance, Polymorphism, and Virtual functions.
// ============================================================================

module sv_oops_practice;

  // --------------------------------------------------------------------------
  // Base Class: Transaction
  // --------------------------------------------------------------------------
  class transaction;
    // TODO 1: Declare two random variables: 'addr' (32-bit bit) and 'data' (32-bit bit).

    // TODO 2: Write a basic constraint for 'addr' to be less than 32'h1000.

    // TODO 3: Create a virtual function void 'display()' to print addr and data.

  endclass

  // --------------------------------------------------------------------------
  // Extended Class: write_transaction
  // --------------------------------------------------------------------------
  // TODO 4: Extend 'transaction' to create 'write_transaction'
  class write_transaction extends transaction;
    // TODO 5: Add a new bit variable 'write_en' and set it to 1 by default.

    // TODO 6: Override the 'display()' function to also print 'write_en'.
    // (Hint: Remember to use 'super.display()' if you want to reuse base class print)

  endclass

  // --------------------------------------------------------------------------
  // Test Block
  // --------------------------------------------------------------------------
  initial begin
    // TODO 7: Declare a handle for the base class 'transaction' named 'tx'.

    // TODO 8: Declare a handle for 'write_transaction' named 'wr_tx'.

    // TODO 9: Instantiate 'wr_tx' and randomize it.

    // TODO 10: Polymorphism in action: Assign 'wr_tx' to 'tx' and call 'tx.display()'.
    // Observe which display function gets called.

    $display("OOP practice completed.");
    $finish;
  end

endmodule
