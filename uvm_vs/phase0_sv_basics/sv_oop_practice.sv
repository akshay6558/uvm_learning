// -------------------------------------------------------------------------
// SystemVerilog OOP and Data Structures Practice
// -------------------------------------------------------------------------

module sv_oop_practice;

  // -----------------------------------------------------------------------
  // Task 1: Basic OOP & Inheritance
  // -----------------------------------------------------------------------
  class Packet;
    rand bit [7:0] data;

    virtual function void print();
      $display("Packet Data: %0h", data);
    endfunction
  endclass

  // TODO 1: Create an `EthernetPacket` class that extends `Packet`.
  // - Add a `bit [11:0] vlan_id` property.
  // - Override the `print()` function to display BOTH `data` and `vlan_id`.


  // -----------------------------------------------------------------------
  // Task 2: Copying (Deep vs Shallow)
  // -----------------------------------------------------------------------
  class Header;
    bit [15:0] checksum;
  endclass

  class Frame;
    int id;
    Header hdr;

    function new();
      hdr = new();
    endfunction

    // TODO 2: Implement a `copy()` function for deep copying `Frame` objects.
    // Remember to instantiate a new `hdr` or copy its contents properly.

  endclass

  // -----------------------------------------------------------------------
  // Task 3: Queues and Associative Arrays
  // -----------------------------------------------------------------------

  initial begin
    // TODO 3: Declare a queue of integers named `my_queue`.
    // - Push the values 10, 20, 30 to the BACK of the queue.
    // - Pop the front value and print it.


    // TODO 4: Declare an associative array `sparse_mem` with `int` keys and `byte` values.
    // - Write 8'hAA to address 32'h1000.
    // - Write 8'hBB to address 32'h2000.
    // - Check if address 32'h1000 exists and print its value if it does.

  end

endmodule
