// SOLUTION: SystemVerilog OOP & Polymorphism

module oop_practice;

  // ==========================================
  // Base Class
  // ==========================================
  class Packet;
    int addr;

    // TODO 1 SOLUTION:
    function new(int addr = 0);
      this.addr = addr;
    endfunction

    // TODO 2 SOLUTION:
    virtual function void display();
      $display("Base Packet: Addr=%0d", addr);
    endfunction
  endclass

  // ==========================================
  // Derived Class
  // ==========================================
  class ErrorPacket extends Packet;
    int error_code;

    // TODO 3 SOLUTION:
    function new(int addr = 0, int error_code = 0);
      super.new(addr);
      this.error_code = error_code;
    endfunction

    // TODO 4 SOLUTION:
    virtual function void display();
      $display("Error Packet: Addr=%0d, Error=%0d", addr, error_code);
    endfunction
  endclass

  // ==========================================
  // Test Block
  // ==========================================
  initial begin
    Packet p_base;
    ErrorPacket p_err;

    // TODO 5 SOLUTION:
    p_base = new(10);

    // TODO 6 SOLUTION:
    p_err = new(20, 404);

    // TODO 7 SOLUTION:
    p_base.display(); // Prints Base Packet...

    // TODO 8 SOLUTION:
    p_err.display(); // Prints Error Packet...

    // --- Polymorphism Test ---
    $display("--- Polymorphism Test ---");

    // TODO 9 SOLUTION:
    p_base = p_err; // Base handle points to derived object

    // TODO 10 SOLUTION:
    p_base.display(); // Prints "Error Packet:..." because of the 'virtual' keyword!
  end

endmodule
