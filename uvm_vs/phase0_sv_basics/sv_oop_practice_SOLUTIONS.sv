// -------------------------------------------------------------------------
// SystemVerilog OOP and Data Structures Practice - SOLUTIONS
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

  // SOLUTION 1
  class EthernetPacket extends Packet;
    bit [11:0] vlan_id;

    virtual function void print();
      super.print(); // Optional: print base class properties
      $display("EthernetPacket VLAN ID: %0h", vlan_id);
    endfunction
  endclass


  // -----------------------------------------------------------------------
  // Task 2: Copying (Deep vs Shallow)
  // -----------------------------------------------------------------------
  class Header;
    bit [15:0] checksum;

    function void copy(Header rhs);
      this.checksum = rhs.checksum;
    endfunction
  endclass

  class Frame;
    int id;
    Header hdr;

    function new();
      hdr = new();
    endfunction

    // SOLUTION 2
    virtual function void copy(Frame rhs);
      this.id = rhs.id;
      this.hdr.copy(rhs.hdr); // Deep copy of nested object
    endfunction
  endclass

  // -----------------------------------------------------------------------
  // Task 3: Queues and Associative Arrays
  // -----------------------------------------------------------------------

  initial begin
    // SOLUTION 3
    int my_queue[$];
    int popped_val;

    my_queue.push_back(10);
    my_queue.push_back(20);
    my_queue.push_back(30);

    popped_val = my_queue.pop_front();
    $display("Popped value: %0d", popped_val);


    // SOLUTION 4
    byte sparse_mem[int];

    sparse_mem[32'h1000] = 8'hAA;
    sparse_mem[32'h2000] = 8'hBB;

    if (sparse_mem.exists(32'h1000)) begin
      $display("Data at 0x1000: %0h", sparse_mem[32'h1000]);
    end

  end

endmodule
