`timescale 1ns/1ps

module sv_oop_concepts;

  // =========================================================================
  // TOPIC 1: Classes, Inheritance, and Polymorphism
  // =========================================================================

  // Base Class
  class transaction;
    rand bit [31:0] addr;
    rand bit [31:0] data;

    // TODO 1: Add a constructor `new` to initialize addr and data to 0


    // TODO 2: Create a virtual function `display` to print addr and data

  endclass

  // Derived Class
  class read_transaction extends transaction;
    // TODO 3: Add a property `read_enable` (bit type, default 1)


    // TODO 4: Override the `display` function to also print `read_enable`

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

    // TODO 5: Implement a deep `copy` function.
    // It should copy `id` and also deep copy the `trans` object.


  endclass

  initial begin
    transaction tr_base;
    read_transaction tr_read;
    axi_packet pkt1, pkt2;

    $display("--- OOP Concepts Test ---");

    // TODO 6: Instantiate `tr_read`, randomize it, and assign it to `tr_base`
    // Then call `tr_base.display()`. This tests polymorphism!


    // TODO 7: Test the deep copy
    // Instantiate pkt1, assign pkt1.id = 5, pkt1.trans.addr = 32'hAA.
    // Instantiate pkt2, call pkt2.copy(pkt1).
    // Change pkt2.trans.addr to 32'hBB.
    // Print pkt1.trans.addr to prove deep copy worked (it should still be AA).


  end

endmodule
