// -------------------------------------------------------------------------
// Phase 0 Solution: SystemVerilog OOPs Basics
// Topic: Classes, Handles, Shallow vs Deep Copy, Polymorphism
// -------------------------------------------------------------------------

module sv_oops_solution;

  // ---------------------------------------------------------
  // 1. Basic Class and Constructor
  // ---------------------------------------------------------
  class Header;
    int packet_id;
    int length;

    // TODO 1: Create a custom constructor (new function)
    function new(int id, int len);
      packet_id = id;
      length = len;
    endfunction
  endclass

  // ---------------------------------------------------------
  // 2. Composition and Copying
  // ---------------------------------------------------------
  class Packet;
    bit [31:0] addr;
    Header hdr; // Handle to another class

    function new(int id, int len);
      // TODO 2: Allocate memory for the 'hdr' object
      hdr = new(id, len);
    endfunction

    // TODO 3: Implement a deep copy function.
    function Packet copy();
      Packet p = new(this.hdr.packet_id, this.hdr.length); // Create new Packet AND Header
      p.addr = this.addr; // Copy simple properties
      return p;
    endfunction

    virtual function void print();
      $display("Packet - Addr: %0h, ID: %0d, Len: %0d", addr, hdr.packet_id, hdr.length);
    endfunction
  endclass

  // ---------------------------------------------------------
  // 3. Inheritance and Polymorphism
  // ---------------------------------------------------------

  // TODO 4: Create an 'ErrorPacket' class that extends 'Packet'.
  class ErrorPacket extends Packet;
    bit error_flag;

    // Call parent's constructor using 'super'
    function new(int id, int len);
      super.new(id, len);
    endfunction

    // Override the virtual print() function
    virtual function void print();
      $display("ErrorPacket - Addr: %0h, ID: %0d, Len: %0d, Error: %0b",
               addr, hdr.packet_id, hdr.length, error_flag);
    endfunction
  endclass


  // ---------------------------------------------------------
  // Testbench execution
  // ---------------------------------------------------------
  initial begin
    Packet p1, p2, p3;
    // Handle for polymorphism test
    Packet poly_h;
    ErrorPacket ep;

    $display("--- Starting OOPs Solution ---");

    // Test 1: Instantiation
    p1 = new(101, 64);
    p1.addr = 32'hA000;
    $display("Original P1:");
    p1.print();

    // Test 2: Shallow Copy
    // TODO 5: Create a shallow copy of p1 into p2.
    p2 = new p1;

    // Modify p2's header to prove it's a shallow copy (it will affect p1)
    if (p2 != null) p2.hdr.packet_id = 999;

    $display("\nAfter Shallow Copy modification:");
    $display("P1 (Original - ID became 999 because they share the Header object!):");
    p1.print();
    $display("P2 (Shallow Copy):");
    p2.print();


    // Test 3: Deep Copy
    // Reset p1
    p1.hdr.packet_id = 101;

    // TODO 6: Create a deep copy of p1 into p3 using your custom copy() method.
    p3 = p1.copy();

    // Modify p3's header to prove it's a deep copy (it will NOT affect p1)
    if (p3 != null) p3.hdr.packet_id = 555;

    $display("\nAfter Deep Copy modification:");
    $display("P1 (Original - ID remained 101!):");
    p1.print();
    $display("P3 (Deep Copy - ID became 555!):");
    p3.print();


    // Test 4: Polymorphism
    // TODO 7: Instantiate an ErrorPacket object 'ep'. Assign it to base handle.

    ep = new(202, 128);
    ep.addr = 32'hDEAD;
    ep.error_flag = 1;

    // Assign derived class object to base class handle
    poly_h = ep;

    $display("\nPolymorphism Test:");
    // Because print() is virtual, calling it through poly_h (a Packet handle)
    // executes the print() function inside ErrorPacket because that's the ACTUAL
    // object type it's pointing to. This is polymorphism in action!
    poly_h.print(); // Output will be "ErrorPacket - ..."

  end
endmodule
