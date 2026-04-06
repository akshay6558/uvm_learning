// Phase 0: SV OOP Practice
// Goal: Implement classes, inheritance, and a custom clone() method

module sv_oop_practice;

  // 1. Base Class: Transaction
  class Transaction;
    rand bit [31:0] addr;

    function new(bit [31:0] a = 0);
      addr = a;
    endfunction

    // TODO 1: Create a virtual function 'display' that prints the addr
    // ...

    // TODO 2: Create a virtual function 'clone' that returns a Transaction handle
    // Hint: It should create a new Transaction and copy 'this.addr'
    // ...
  endclass

  // 2. Child Class: WriteTransaction (Inherits from Transaction)
  // TODO 3: Define WriteTransaction extending Transaction
  // Add a 'rand bit [31:0] data' property
  // ...

    // TODO 4: Override the 'new' function to accept both 'a' (addr) and 'd' (data)
    // Make sure to call super.new()
    // ...

    // TODO 5: Override the 'display' function to print both addr and data
    // ...

    // TODO 6: Override the 'clone' function
    // It should return a Transaction handle, but instantiate a WriteTransaction
    // ...

  // Testbench execution
  initial begin
    Transaction tr_base;
    // WriteTransaction wr_tr1, wr_tr2; // Uncomment after implementing WriteTransaction

    $display("--- Starting OOP Practice ---");

    // TODO 7: Create wr_tr1 with addr=32'hAA and data=32'hBB
    // ...

    // TODO 8: Call display on wr_tr1
    // ...

    // TODO 9: Use clone() to copy wr_tr1 into wr_tr2.
    // You will need to use $cast since clone() returns a base class handle!
    // ...

    // TODO 10: Change wr_tr2 data to 32'hCC and display both to prove deep copy
    // ...

    $display("--- OOP Practice Done ---");
  end

endmodule
