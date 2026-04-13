// ==============================================================================
// SystemVerilog OOP Practice - SOLUTIONS
// ==============================================================================

// TODO 1: Define a base class called 'transaction'
// - Give it two logic [31:0] properties: addr and data
// - Add a virtual function void display() that prints addr and data

class transaction;
  logic [31:0] addr;
  logic [31:0] data;

  virtual function void display();
    $display("Base Transaction - Addr: %0h, Data: %0h", addr, data);
  endfunction
endclass

// TODO 2: Define a derived class 'extended_transaction' that extends 'transaction'
// - Add a logic [3:0] property: id
// - Override the display() function to print id, addr, and data
// - Call the super.display() if appropriate

class extended_transaction extends transaction;
  logic [3:0] id;

  virtual function void display();
    $display("Extended Transaction - ID: %0h", id);
    super.display(); // Calls the base class display
  endfunction
endclass

module test_oop;
  initial begin
    // TODO 3: Instantiate both classes, assign values, and call their display methods
    // Demonstrate polymorphism by assigning the extended class handle to the base class handle
    // and calling display().

    transaction base_tr;
    extended_transaction ext_tr;

    base_tr = new();
    base_tr.addr = 32'h1000;
    base_tr.data = 32'hDEADBEEF;

    ext_tr = new();
    ext_tr.addr = 32'h2000;
    ext_tr.data = 32'hCAFEBABE;
    ext_tr.id   = 4'hA;

    $display("--- Calling display on Base object ---");
    base_tr.display();

    $display("--- Calling display on Extended object ---");
    ext_tr.display();

    $display("--- Demonstrating Polymorphism ---");
    base_tr = ext_tr; // Base handle points to extended object
    base_tr.display(); // Should call the extended display method
  end
endmodule
