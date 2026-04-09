// sv_oop_practice.sv

module sv_oop_practice;

  // ---------------------------------------------------------
  // Base Class Definition
  // ---------------------------------------------------------
  class BasePacket;
    int addr;
    int data;

    // TODO 1: Create a constructor new() that initializes addr and data to 0

    // TODO 2: Create a virtual function void display() that prints addr and data
    // Use $display("BasePacket: Addr=%0d, Data=%0d", addr, data);

  endclass

  // ---------------------------------------------------------
  // Extended Class Definition
  // ---------------------------------------------------------
  // TODO 3: Create a class ErrorPacket that extends BasePacket
  class ErrorPacket; // Fix this line to use 'extends'

    bit error_flag;

    // TODO 4: Create a constructor that calls super.new() and sets error_flag to 1

    // TODO 5: Override the virtual display() function.
    // It should print addr, data, and error_flag.

  endclass

  // ---------------------------------------------------------
  // Execution Block
  // ---------------------------------------------------------
  initial begin
    BasePacket bp;
    ErrorPacket ep;

    $display("--- Starting OOP Practice ---");

    // TODO 6: Instantiate ErrorPacket into the 'ep' handle

    // TODO 7: Assign values to ep.addr and ep.data

    // TODO 8: Assign the child handle (ep) to the parent handle (bp)
    // This demonstrates polymorphism

    // TODO 9: Call the display() method using the base handle (bp)
    // Because display() is virtual, it should call ErrorPacket's display!

  end

endmodule