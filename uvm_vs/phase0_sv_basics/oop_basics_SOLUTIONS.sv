// ====================================================================
// SystemVerilog OOP Basics - Solutions File
// ====================================================================

module oop_basics_test;

  // --------------------------------------------------------
  // 1. Base Class Definition
  // --------------------------------------------------------
  class Packet;
    int id;
    string name;

    function new(string name = "BasePacket");
      this.name = name;
    endfunction

    virtual function void display();
      $display("Packet ID: %0d, Name: %s", id, name);
    endfunction
  endclass

  // --------------------------------------------------------
  // 2. Derived Class Definition
  // --------------------------------------------------------
  class EthernetPacket extends Packet;
    logic [31:0] dest_mac;

    function new(string name = "EthPacket");
      super.new(name); // Call base class constructor
    endfunction

    virtual function void display();
      super.display(); // Call base display
      $display("  -> Dest MAC: %0h", dest_mac);
    endfunction
  endclass

  // --------------------------------------------------------
  // 3. Main Test Execution
  // --------------------------------------------------------
  initial begin
    Packet pkt_base;
    EthernetPacket pkt_eth;

    // Instantiate and use base packet
    $display("--- Base Packet ---");
    pkt_base = new();
    pkt_base.id = 1;
    pkt_base.display();

    // Instantiate and use derived packet
    $display("\n--- Ethernet Packet ---");
    pkt_eth = new();
    pkt_eth.id = 2;
    pkt_eth.dest_mac = 32'hDEADBEEF;
    pkt_eth.display();

    // Demonstrate Polymorphism
    $display("\n--- Polymorphism Demo ---");
    pkt_base = pkt_eth; // Base handle points to derived object
    // Because display() is virtual, this calls EthernetPacket's display()
    pkt_base.display();

    $display("\n--- Test Completed ---");
  end

endmodule
