// sv_oop.sv
// Practice File: Object-Oriented Programming

module test_oop;

  class Packet;
    int addr;
    int data;

    // Constructor
    function new(int a = 0, int d = 0);
      addr = a;
      data = d;
    endfunction

    // TODO 1: Create a virtual function void display()
    // It should print the addr and data values.

  endclass

  // TODO 2: Create a class ErrorPacket that extends Packet
  // It should have an extra bit 'err_flag'
  // Override the new() constructor to initialize err_flag
  // Override the display() function to also print err_flag

  initial begin
    Packet p;
    // TODO 3: Declare a handle for ErrorPacket named ep

    // TODO 4: Instantiate p and ep with some values

    // TODO 5: Assign ep to p (Base handle = Derived object)

    // TODO 6: Call p.display(). Observe which display function is called.

  end

endmodule
