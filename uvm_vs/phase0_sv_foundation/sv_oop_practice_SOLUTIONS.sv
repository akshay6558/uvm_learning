// sv_oop_practice_SOLUTIONS.sv

module sv_oop_practice_SOLUTIONS;

  // ---------------------------------------------------------
  // Base Class Definition
  // ---------------------------------------------------------
  class BasePacket;
    int addr;
    int data;

    // TODO 1: Create a constructor new() that initializes addr and data to 0
    function new();
      addr = 0;
      data = 0;
    endfunction

    // TODO 2: Create a virtual function void display() that prints addr and data
    virtual function void display();
      $display("BasePacket: Addr=%0d, Data=%0d", addr, data);
    endfunction

  endclass

  // ---------------------------------------------------------
  // Extended Class Definition
  // ---------------------------------------------------------
  // TODO 3: Create a class ErrorPacket that extends BasePacket
  class ErrorPacket extends BasePacket;

    bit error_flag;

    // TODO 4: Create a constructor that calls super.new() and sets error_flag to 1
    function new();
      super.new();
      error_flag = 1;
    endfunction

    // TODO 5: Override the virtual display() function.
    virtual function void display();
      $display("ErrorPacket: Addr=%0d, Data=%0d, ErrorFlag=%0b", addr, data, error_flag);
    endfunction

  endclass

  // ---------------------------------------------------------
  // Execution Block
  // ---------------------------------------------------------
  initial begin
    BasePacket bp;
    ErrorPacket ep;

    $display("--- Starting OOP Practice ---");

    // TODO 6: Instantiate ErrorPacket into the 'ep' handle
    ep = new();

    // TODO 7: Assign values to ep.addr and ep.data
    ep.addr = 32'hAABB;
    ep.data = 32'h1234;

    // TODO 8: Assign the child handle (ep) to the parent handle (bp)
    bp = ep;

    // TODO 9: Call the display() method using the base handle (bp)
    // Because display() is virtual, it should call ErrorPacket's display!
    bp.display();

  end

endmodule