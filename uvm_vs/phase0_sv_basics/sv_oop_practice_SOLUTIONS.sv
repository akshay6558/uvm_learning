// sv_oop_practice_SOLUTIONS.sv

module sv_oop_practice;

  // ---------------------------------------------------------
  // Base Class
  // ---------------------------------------------------------
  class Transaction;
    rand bit [31:0] addr;
    rand bit [31:0] data;

    // TODO 1: Create a virtual function named 'print' returning void.
    virtual function void print();
      $display("Base Transaction: Addr=%0h, Data=%0h", addr, data);
    endfunction

  endclass

  // ---------------------------------------------------------
  // Derived Class
  // ---------------------------------------------------------
  class ErrorTransaction extends Transaction;
    bit error_flag;

    // TODO 2: Override the virtual function 'print'.
    virtual function void print();
      super.print(); // Call parent print
      $display("Error Flag = %0b", error_flag);
    endfunction

  endclass

  // ---------------------------------------------------------
  // Test Block
  // ---------------------------------------------------------
  initial begin
    // TODO 3: Declare a handle of type 'Transaction' named 'base_tx'
    Transaction base_tx;
    // TODO 4: Declare a handle of type 'ErrorTransaction' named 'err_tx'
    ErrorTransaction err_tx;

    // TODO 5: Instantiate the objects using 'new()'
    base_tx = new();
    err_tx = new();

    // Give some values to test
    base_tx.addr = 32'hAAAA_BBBB;
    base_tx.data = 32'h1111_2222;

    err_tx.addr = 32'hCCCC_DDDD;
    err_tx.data = 32'h3333_4444;
    err_tx.error_flag = 1'b1;

    // TODO 6: Call the 'print()' method on both objects
    $display("--- Direct Handle Calls ---");
    base_tx.print();
    err_tx.print();

    // TODO 7: Polymorphism Test
    $display("--- Polymorphism Test ---");
    // Assign err_tx to base_tx (base handle points to derived object)
    base_tx = err_tx;
    // Call base_tx.print() and observe what happens!
    // Because print() is virtual, it calls ErrorTransaction::print()
    base_tx.print();

  end

endmodule
