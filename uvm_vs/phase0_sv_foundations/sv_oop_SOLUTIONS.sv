// Solution File: SystemVerilog OOP Foundations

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

  // SOLUTION 1: Virtual display function
  virtual function void display();
    $display("[%s] Addr: 0x%0h, Data: 0x%0h", name, addr, data);
  endfunction

endclass


// ==========================================
// Extended Class Definition
// ==========================================
// SOLUTION 2: Extend base class
class axi_packet extends base_packet;
  rand bit write_enable;

  // SOLUTION 3: Constructor passing to super
  function new(string name = "axi_packet");
    super.new(name);
  endfunction

  // SOLUTION 4: Override virtual function
  virtual function void display();
    super.display(); // Call base implementation
    $display("[%s] Write Enable: %0b", name, write_enable);
  endfunction

endclass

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
    void'(bp.randomize());
    bp.display();

    // Create and randomise axi packet
    ap = new("My AXI");
    void'(ap.randomize());
    ap.display();

    // Test polymorphism
    $display("--- Testing Polymorphism ---");
    poly_p = ap; // Base handle pointing to extended object
    poly_p.display(); // axi_packet's display() gets called because it's virtual!
  end
endmodule
