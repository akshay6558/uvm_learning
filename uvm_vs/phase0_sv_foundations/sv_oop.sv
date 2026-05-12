// Practice File: SystemVerilog OOP Foundations

// ==========================================
// Base Class Definition
// ==========================================
class base_packet;
  rand bit [31:0] addr;
  rand bit [31:0] data;
  string name;

  // Constructor
  function new(string name = "base_packet");
    this.name = name;
  endfunction

  // TODO 1: Create a virtual function `display()` that prints the name, addr, and data.
  // ...


endclass


// ==========================================
// Extended Class Definition
// ==========================================
// TODO 2: Create a class `axi_packet` that extends `base_packet`.
// It should add a `rand bit write_enable` property.


  // TODO 3: Create a constructor that passes the name to the base class (super.new).


  // TODO 4: Override the virtual `display()` function to also print `write_enable`.
  // Make sure to call `super.display()` first!



// ==========================================
// Test Module
// ==========================================
module test_oop;
  initial begin
    base_packet bp;
    axi_packet ap;

    // Polymorphism test
    base_packet poly_p;

    $display("--- Starting OOP Test ---");

    // Create and randomise base packet
    bp = new("My Base");
    bp.randomize();
    bp.display();

    // Create and randomise axi packet
    ap = new("My AXI");
    ap.randomize();
    ap.display();

    // Test polymorphism
    $display("--- Testing Polymorphism ---");
    poly_p = ap; // Base handle pointing to extended object
    poly_p.display(); // Which display() gets called?
  end
endmodule
