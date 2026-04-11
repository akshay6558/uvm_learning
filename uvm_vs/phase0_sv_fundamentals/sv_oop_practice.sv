// Practice File: SystemVerilog OOP & Polymorphism
// Complete the TODOs to get the code working!

module oop_practice;

  // ==========================================
  // Base Class
  // ==========================================
  class Packet;
    int addr;

    // TODO 1: Create a constructor (new function) that accepts an integer
    // address and assigns it to 'addr'. Default it to 0.

    // TODO 2: Create a virtual function void display().
    // Inside, use $display to print "Base Packet: Addr=%0d", addr.

  endclass

  // ==========================================
  // Derived Class
  // ==========================================
  class ErrorPacket extends Packet;
    int error_code;

    // TODO 3: Create a constructor that accepts an address and an error_code.
    // Call the base class constructor using super.new(address).
    // Then assign the error_code.

    // TODO 4: Override the display() function.
    // Use $display to print "Error Packet: Addr=%0d, Error=%0d", addr, error_code.

  endclass

  // ==========================================
  // Test Block
  // ==========================================
  initial begin
    Packet p_base;
    ErrorPacket p_err;

    // TODO 5: Instantiate p_base with address 10

    // TODO 6: Instantiate p_err with address 20 and error_code 404

    // TODO 7: Call the display() method on p_base

    // TODO 8: Call the display() method on p_err

    // --- Polymorphism Test ---
    $display("--- Polymorphism Test ---");
    // TODO 9: Assign p_err to p_base handle

    // TODO 10: Call the display() method on p_base. What gets printed?

  end

endmodule
