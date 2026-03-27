// Phase 3: OOP Basics Solution
// Goal: Practice creating classes, using inheritance, and polymorphism.

module practice_oop_basics;

  // --------------------------------------------------------------------
  // TODO 1: Create a base class called 'transaction'
  // - Add an integer property called 'id'
  // - Add a virtual function called 'print' that displays "Base Transaction, ID: <id>"
  // --------------------------------------------------------------------
  class transaction;
    int id;
    virtual function void print();
      $display("Base Transaction, ID: %0d", id);
    endfunction
  endclass

  // --------------------------------------------------------------------
  // TODO 2: Create a child class called 'axi_transaction' that extends 'transaction'
  // - Add a bit[31:0] property called 'addr'
  // - Override the 'print' function to display "AXI Transaction, ID: <id>, Addr: <addr>"
  // --------------------------------------------------------------------
  class axi_transaction extends transaction;
    bit [31:0] addr;
    function void print();
      $display("AXI Transaction, ID: %0d, Addr: %0h", id, addr);
    endfunction
  endclass

  initial begin
    // --------------------------------------------------------------------
    // TODO 3: Polymorphism Practice
    // - Declare a handle of type 'transaction' (base class) named 'tr_h'
    // - Declare a handle of type 'axi_transaction' (child class) named 'axi_h'
    // - Create a new 'axi_transaction' object and assign it to 'axi_h'
    // - Set 'axi_h.id' to 10 and 'axi_h.addr' to 32'hDEADBEEF
    // - Assign 'axi_h' to 'tr_h' (Parent points to child)
    // - Call 'tr_h.print()'
    //
    // EXPECTED OUTPUT: "AXI Transaction, ID: 10, Addr: DEADBEEF"
    // --------------------------------------------------------------------
    transaction tr_h;
    axi_transaction axi_h;

    axi_h = new();
    axi_h.id = 10;
    axi_h.addr = 32'hDEADBEEF;

    tr_h = axi_h;
    tr_h.print(); // Polymorphism in action!
  end

endmodule
