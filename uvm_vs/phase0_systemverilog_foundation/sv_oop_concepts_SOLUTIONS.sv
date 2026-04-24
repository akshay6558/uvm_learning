`timescale 1ns/1ps

module sv_oop_concepts;

  // =========================================================================
  // TOPIC 1: Classes, Inheritance, and Polymorphism
  // =========================================================================

  // Base Class
  class transaction;
    rand bit [31:0] addr;
    rand bit [31:0] data;

    // SOLUTION 1: Constructor
    function new();
      addr = 0;
      data = 0;
    endfunction

    // SOLUTION 2: Virtual display
    virtual function void display();
      $display("Transaction - Addr: %0h, Data: %0h", addr, data);
    endfunction

    // Helper for deep copy
    function void copy(transaction rhs);
      this.addr = rhs.addr;
      this.data = rhs.data;
    endfunction
  endclass

  // Derived Class
  class read_transaction extends transaction;
    // SOLUTION 3: Property
    bit read_enable = 1;

    // SOLUTION 4: Overridden display
    virtual function void display();
      $display("Read Transaction - Addr: %0h, Data: %0h, RE: %0b", addr, data, read_enable);
    endfunction
  endclass

  // =========================================================================
  // TOPIC 2: Copy and Clone (Deep vs Shallow)
  // =========================================================================

  class axi_packet;
    bit [7:0] id;
    transaction trans; // Object handle inside class

    function new();
      trans = new();
    endfunction

    // SOLUTION 5: Deep copy implementation
    function void copy(axi_packet rhs);
      if (rhs == null) return;
      this.id = rhs.id;
      // Deep copy: we must copy the contents of the object, not just the handle
      this.trans.copy(rhs.trans);
    endfunction
  endclass

  initial begin
    transaction tr_base;
    read_transaction tr_read;
    axi_packet pkt1, pkt2;

    $display("--- OOP Concepts Test ---");

    // SOLUTION 6: Polymorphism test
    tr_read = new();
    assert(tr_read.randomize());
    tr_base = tr_read; // Base class handle pointing to derived class object
    tr_base.display(); // Should call derived class display()

    // SOLUTION 7: Deep copy test
    pkt1 = new();
    pkt1.id = 5;
    pkt1.trans.addr = 32'hAA;

    pkt2 = new();
    pkt2.copy(pkt1);

    pkt2.trans.addr = 32'hBB; // Modify pkt2

    $display("PKT1 Addr: %0h (Expected: aa)", pkt1.trans.addr);
    $display("PKT2 Addr: %0h (Expected: bb)", pkt2.trans.addr);

  end

endmodule
