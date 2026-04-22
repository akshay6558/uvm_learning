// sv_oop_SOLUTIONS.sv
// Solution File: Object-Oriented Programming

module test_oop;

  class Packet;
    int addr;
    int data;

    function new(int a = 0, int d = 0);
      addr = a;
      data = d;
    endfunction

    // Solution 1
    virtual function void display();
      $display("Packet: Addr=%0d, Data=%0d", addr, data);
    endfunction
  endclass

  // Solution 2
  class ErrorPacket extends Packet;
    bit err_flag;

    function new(int a = 0, int d = 0, bit e = 0);
      super.new(a, d); // Call base constructor
      err_flag = e;
    endfunction

    virtual function void display();
      $display("ErrorPacket: Addr=%0d, Data=%0d, Err=%0b", addr, data, err_flag);
    endfunction
  endclass

  initial begin
    Packet p;
    // Solution 3
    ErrorPacket ep;

    // Solution 4
    p = new(10, 100);
    ep = new(20, 200, 1);

    // Solution 5
    p = ep; // Polymorphism: Base handle points to derived object

    // Solution 6
    p.display(); // Calls ErrorPacket's display because it's virtual
  end

endmodule
