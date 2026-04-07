// SystemVerilog OOP Practice File - SOLUTIONS

module sv_oop_practice_SOLUTIONS;

  // ---------------------------------------------------------
  // Base Class: Transaction
  // ---------------------------------------------------------
  class transaction;
    rand bit [31:0] addr;
    rand bit [31:0] data;
    bit write_en;

    // TODO 1: Create a custom constructor (new) that initializes write_en to 1
    function new();
      write_en = 1;
    endfunction

    // TODO 2: Write a copy() method that performs a deep copy
    virtual function void copy(transaction rhs);
      if (rhs == null) begin
        $error("Null handle passed to copy()");
        return;
      end
      this.addr = rhs.addr;
      this.data = rhs.data;
      this.write_en = rhs.write_en;
    endfunction

    // TODO 3: Write a clone() method that creates a new object and copies properties
    virtual function transaction clone();
      transaction t = new();
      t.copy(this);
      return t;
    endfunction

    // TODO 4: Write a print() method to display addr, data, and write_en
    virtual function void print();
      $display("Transaction - Addr: %0h, Data: %0h, Write: %0b", addr, data, write_en);
    endfunction

  endclass

  // ---------------------------------------------------------
  // Derived Class: error_transaction
  // ---------------------------------------------------------
  // TODO 5: Extend 'transaction' to create 'error_transaction'
  class error_transaction extends transaction;

    // TODO 6: Add a new rand bit property 'error_inject'
    rand bit error_inject;

    // TODO 7: Override the print() method to also display 'error_inject'
    virtual function void print();
      super.print();
      $display("  Error Inject: %0b", error_inject);
    endfunction

    // TODO 8: Override copy() and clone() methods for the derived class
    virtual function void copy(transaction rhs);
      error_transaction rhs_err;
      super.copy(rhs); // Copy base properties
      if ($cast(rhs_err, rhs)) begin
        this.error_inject = rhs_err.error_inject;
      end else begin
        $error("Cast failed in error_transaction copy()");
      end
    endfunction

    virtual function transaction clone();
      error_transaction t = new();
      t.copy(this);
      return t;
    endfunction

  endclass


  // ---------------------------------------------------------
  // Test Block
  // ---------------------------------------------------------
  initial begin
    // TODO 9: Declare handles for transaction and error_transaction
    error_transaction tr1, tr2;

    // TODO 10: Create an object of error_transaction, randomize it, and print it
    tr1 = new();
    if(!tr1.randomize()) $error("Randomization failed");
    $display("--- Original Object (tr1) ---");
    tr1.print();

    // TODO 11: Use clone() to create a copy of the error_transaction object
    // Note: clone() returns base class handle, so we need $cast
    if (!$cast(tr2, tr1.clone())) begin
      $error("Cast failed after clone");
    end

    // TODO 12: Modify the cloned object and print both to verify deep copy
    tr2.data = 32'hDEADBEEF;
    $display("--- After Modifying Clone (tr2) ---");
    $display("Original (tr1):");
    tr1.print();
    $display("Clone (tr2):");
    tr2.print();

  end

endmodule
