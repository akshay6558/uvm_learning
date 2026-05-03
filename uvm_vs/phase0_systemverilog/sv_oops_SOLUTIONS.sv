// ============================================================================
// SystemVerilog OOP Solutions
// ============================================================================

module sv_oops_solutions;

  // --------------------------------------------------------------------------
  // Base Class: Transaction
  // --------------------------------------------------------------------------
  class transaction;
    // SOLUTION 1
    rand bit [31:0] addr;
    rand bit [31:0] data;

    // SOLUTION 2
    constraint c_addr { addr < 32'h1000; }

    // SOLUTION 3
    virtual function void display();
      $display("Transaction - Addr: %0h, Data: %0h", addr, data);
    endfunction

  endclass

  // --------------------------------------------------------------------------
  // Extended Class: write_transaction
  // --------------------------------------------------------------------------
  // SOLUTION 4
  class write_transaction extends transaction;
    // SOLUTION 5
    bit write_en = 1;

    // SOLUTION 6
    virtual function void display();
      super.display();
      $display("Write Transaction - write_en: %0b", write_en);
    endfunction

  endclass

  // --------------------------------------------------------------------------
  // Test Block
  // --------------------------------------------------------------------------
  initial begin
    // SOLUTION 7
    transaction tx;

    // SOLUTION 8
    write_transaction wr_tx;

    // SOLUTION 9
    wr_tx = new();
    if (!wr_tx.randomize()) $error("Randomization failed!");

    // SOLUTION 10
    tx = wr_tx;
    tx.display(); // Calls write_transaction's display due to polymorphism (virtual function)

    $display("OOP practice solutions executed.");
    $finish;
  end

endmodule
