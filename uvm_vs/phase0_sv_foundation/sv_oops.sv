// -------------------------------------------------------------------------
// Phase 0 Practice: SystemVerilog OOPs Basics
// Topic: Classes, Handles, Shallow vs Deep Copy, Polymorphism
// -------------------------------------------------------------------------

module sv_oops_practice;

  // ---------------------------------------------------------
  // 1. Basic Class and Constructor
  // ---------------------------------------------------------
  class Header;
    int packet_id;
    int length;

    // TODO 1: Create a custom constructor (new function)
    // It should take 'id' and 'len' as arguments and assign them
    // to 'packet_id' and 'length' respectively.
    //
    // function new(...)
    //   ...
    // endfunction
  endclass

  // ---------------------------------------------------------
  // 2. Composition and Copying
  // ---------------------------------------------------------
  class Packet;
    bit [31:0] addr;
    Header hdr; // Handle to another class

    function new(int id, int len);
      // TODO 2: Allocate memory for the 'hdr' object using its constructor.
      // Pass 'id' and 'len' to the Header constructor.
      //
      // hdr = ...
    endfunction

    // TODO 3: Implement a deep copy function.
    // It should return a new Packet object with the same 'addr',
    // AND a *new* Header object with the same 'packet_id' and 'length'.
    //
    // function Packet copy();
    //   Packet p = new(0, 0); // Dummy values for new()
    //   ...
    //   return p;
    // endfunction

    virtual function void print();
      $display("Packet - Addr: %0h, ID: %0d, Len: %0d", addr, hdr.packet_id, hdr.length);
    endfunction
  endclass

  // ---------------------------------------------------------
  // 3. Inheritance and Polymorphism
  // ---------------------------------------------------------

  // TODO 4: Create an 'ErrorPacket' class that extends 'Packet'.
  // 1. Add a new property: bit error_flag;
  // 2. Create a constructor that calls super.new(id, len)
  // 3. Override the virtual print() function to also display error_flag.
  //
  // class ErrorPacket extends ...
  //   ...
  // endclass


  // ---------------------------------------------------------
  // Testbench execution
  // ---------------------------------------------------------
  initial begin
    Packet p1, p2, p3;
    // Handle for polymorphism test
    // Packet poly_h;
    // ErrorPacket ep;

    $display("--- Starting OOPs Practice ---");

    // Test 1: Instantiation
    p1 = new(101, 64);
    p1.addr = 32'hA000;
    $display("Original P1:");
    p1.print();

    // Test 2: Shallow Copy
    // TODO 5: Create a shallow copy of p1 into p2.
    // p2 = ...

    // Modify p2's header to prove it's a shallow copy (it will affect p1)
    // if (p2 != null) p2.hdr.packet_id = 999;

    // $display("\nAfter Shallow Copy modification:");
    // $display("P1 (Original - ID should be 999):");
    // p1.print();
    // $display("P2 (Shallow Copy):");
    // p2.print();


    // Test 3: Deep Copy
    // Reset p1
    p1.hdr.packet_id = 101;

    // TODO 6: Create a deep copy of p1 into p3 using your custom copy() method.
    // p3 = ...

    // Modify p3's header to prove it's a deep copy (it will NOT affect p1)
    // if (p3 != null) p3.hdr.packet_id = 555;

    // $display("\nAfter Deep Copy modification:");
    // $display("P1 (Original - ID should remain 101):");
    // p1.print();
    // $display("P3 (Deep Copy - ID should be 555):");
    // p3.print();


    // Test 4: Polymorphism
    // TODO 7: Instantiate an ErrorPacket object 'ep'.
    // Set its properties.
    // Assign 'ep' to the base class handle 'poly_h'.
    // Call poly_h.print(). It should call ErrorPacket's print().

    // ep = new(202, 128);
    // ep.addr = 32'hDEAD;
    // ep.error_flag = 1;

    // poly_h = ep;
    // $display("\nPolymorphism Test:");
    // poly_h.print(); // Should print "ErrorPacket..." not just "Packet..."

  end
endmodule
