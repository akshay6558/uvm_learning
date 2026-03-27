// Phase 3: OOP Basics Practice
// Goal: Practice creating classes, using inheritance, and polymorphism.

module practice_oop_basics;

  // --------------------------------------------------------------------
  // TODO 1: Create a base class called 'transaction'
  // - Add an integer property called 'id'
  // - Add a virtual function called 'print' that displays "Base Transaction, ID: <id>"
  // --------------------------------------------------------------------

  // Your code here...

  // --------------------------------------------------------------------
  // TODO 2: Create a child class called 'axi_transaction' that extends 'transaction'
  // - Add a bit[31:0] property called 'addr'
  // - Override the 'print' function to display "AXI Transaction, ID: <id>, Addr: <addr>"
  // --------------------------------------------------------------------

  // Your code here...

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
    // EXPECTED OUTPUT: "AXI Transaction, ID: 10, Addr: 3735928559" (or DEADBEEF in hex)
    // --------------------------------------------------------------------

    // Your code here...

  end

endmodule
