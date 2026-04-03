// ==============================================================================
// SOLUTION: SystemVerilog OOP Basics
// Objective: Understand classes, inheritance, and polymorphism
// ==============================================================================

module sv_oop_basics_tb;

  // Base Class
  class transaction;
    // SOLUTION 1: Declare properties
    bit [31:0] addr;
    bit [31:0] data;
    bit        is_write;

    // SOLUTION 2: Constructor
    function new(bit [31:0] a = 0, bit [31:0] d = 0, bit iw = 0);
      addr = a;
      data = d;
      is_write = iw;
    endfunction

    // SOLUTION 3: Virtual function for polymorphism
    virtual function void display();
      $display("TRANSACTION: addr=0x%0h, data=0x%0h, is_write=%0b", addr, data, is_write);
    endfunction

  endclass

  // Derived Class
  class axi_transaction extends transaction;
    // SOLUTION 4: Additional property
    bit [3:0] burst_len;

    // SOLUTION 5: Constructor with super
    function new(bit [31:0] a = 0, bit [31:0] d = 0, bit iw = 0, bit [3:0] bl = 0);
      super.new(a, d, iw); // Call base constructor
      burst_len = bl;
    endfunction

    // SOLUTION 6: Override display
    virtual function void display();
      super.display(); // Print base class properties
      $display("  -> AXI Extension: burst_len=%0d", burst_len);
    endfunction

  endclass

  initial begin
    transaction tr_base;
    axi_transaction tr_axi;

    // SOLUTION 7: Instantiate and display base
    $display("--- Base Transaction ---");
    tr_base = new(32'h1000, 32'hAABBCCDD, 1);
    tr_base.display();

    // SOLUTION 8: Instantiate and display derived
    $display("\n--- AXI Transaction ---");
    tr_axi = new(32'h2000, 32'h11223344, 0, 4'h8);
    tr_axi.display();

    // SOLUTION 9: Polymorphism demo
    $display("\n--- Polymorphism Demo ---");
    tr_base = tr_axi; // Base handle points to derived object
    tr_base.display(); // Calls the derived class display() because of 'virtual'

  end
endmodule
