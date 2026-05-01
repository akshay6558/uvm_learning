// SystemVerilog OOP Basics Solutions

// Base Class
class packet;
  rand bit [31:0] addr;
  rand bit [31:0] data;

  // TODO 1: Add a constructor that initializes addr and data to 0
  function new();
    this.addr = 32'h0;
    this.data = 32'h0;
  endfunction

  // TODO 2: Create a virtual function void display()
  virtual function void display();
    $display("[PACKET] Addr: %0h, Data: %0h", addr, data);
  endfunction

endclass

// Derived Class
// TODO 3: Create an error_packet class that extends packet
class error_packet extends packet;
  rand bit error_flag;

  // Override the display() function
  virtual function void display();
    $display("[ERROR_PACKET] Addr: %0h, Data: %0h, Error: %0b", addr, data, error_flag);
  endfunction
endclass

// Test Module
module test;
  packet p;
  // TODO 4: Declare an error_packet handle 'ep'
  error_packet ep;

  initial begin
    // TODO 5: Create objects for both p and ep
    p = new();
    ep = new();

    // TODO 6: Randomize both objects
    void'(p.randomize());
    void'(ep.randomize());

    // TODO 7: Call display() on both objects
    $display("--- Direct Calls ---");
    p.display();
    ep.display();

    // Polymorphism test
    // TODO 8: Assign ep to p, then call p.display()
    $display("--- Polymorphism ---");
    p = ep;
    p.display(); // Calls error_packet's display!
  end
endmodule