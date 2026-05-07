// ====================================================================
// SystemVerilog OOP Basics - Practice File
// ====================================================================
// Goal: Practice basic class creation, inheritance, and polymorphism
// ====================================================================

module oop_basics_test;

  // --------------------------------------------------------
  // 1. Base Class Definition
  // --------------------------------------------------------
  // TODO 1: Create a base class named 'Packet'
  // - Add an integer property 'id'
  // - Add a string property 'name'
  // - Add a constructor (new) to initialize 'name' (default "BasePacket")
  // - Add a virtual function 'display()' that prints id and name
  class Packet;
    // ... your code here ...
  endclass

  // --------------------------------------------------------
  // 2. Derived Class Definition
  // --------------------------------------------------------
  // TODO 2: Create a derived class 'EthernetPacket' extending 'Packet'
  // - Add a logic [31:0] property 'dest_mac'
  // - Override the constructor to initialize 'name' to "EthPacket"
  // - Override the 'display()' function to also print 'dest_mac'
  class EthernetPacket; // ... extends ...
    // ... your code here ...
  endclass

  // --------------------------------------------------------
  // 3. Main Test Execution
  // --------------------------------------------------------
  initial begin
    // TODO 3: Declare handles for Packet (base) and EthernetPacket (derived)

    // TODO 4: Instantiate the base packet, set id=1, and call display()

    // TODO 5: Instantiate the ethernet packet, set id=2, dest_mac=32'hDEADBEEF, and call display()

    // TODO 6: Demonstrate Polymorphism
    // Assign the ethernet packet handle to the base packet handle.
    // Call display() on the base packet handle. Which display gets called?

    $display("--- Test Completed ---");
  end

endmodule
