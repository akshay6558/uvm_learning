// SystemVerilog OOP Basics - SOLUTIONS

class base_packet;
  // TODO 1: Declare properties
  bit [31:0] addr;
  bit [31:0] data;

  // TODO 2: Write a custom constructor
  function new(bit [31:0] a = 0, bit [31:0] d = 0);
    this.addr = a;
    this.data = d;
  endfunction

  // TODO 3: Write a virtual function 'display'
  virtual function void display();
    $display("[BASE] Addr: %0h, Data: %0h", addr, data);
  endfunction
endclass

// TODO 4: Create a derived class
class extended_packet extends base_packet;
  bit [3:0] id;

  function new(bit [31:0] a = 0, bit [31:0] d = 0, bit [3:0] i = 0);
    super.new(a, d);
    this.id = i;
  endfunction

  virtual function void display();
    $display("[EXT] ID: %0d, Addr: %0h, Data: %0h", id, addr, data);
  endfunction
endclass

module test_oop;
  initial begin
    // TODO 5 & 6: Polymorphism demonstration
    base_packet bp;
    extended_packet ep;

    bp = new(32'h100, 32'hAA);
    ep = new(32'h200, 32'hBB, 4'h5);

    $display("Calling via own handles:");
    bp.display();
    ep.display();

    $display("\nCalling via base handle (Polymorphism):");
    bp = ep; // Base handle points to extended object
    bp.display(); // Should call extended_packet's display
  end
endmodule
