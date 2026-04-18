// Practice: SystemVerilog Copy vs Clone - SOLUTIONS

class Header;
  bit [7:0] length;
endclass

class Packet;
  bit [31:0] addr;
  Header hdr;

  function new();
    hdr = new();
  endfunction

  function void copy(Packet rhs);
    this.addr = rhs.addr;
    this.hdr = new(); // Create new header object for deep copy
    this.hdr.length = rhs.hdr.length;
  endfunction

endclass

module test_copy;
  initial begin
    Packet p1, p2, p3;

    p1 = new();
    p1.addr = 32'h100;
    p1.hdr.length = 8'h10;

    // Shallow copy
    p2 = new p1;

    // Deep copy
    p3 = new();
    p3.copy(p1);

    // Changing p1
    p1.addr = 32'h200;
    p1.hdr.length = 8'h20;

    // Output verification
    $display("Shallow Copy (p2.hdr.length): %0h (Expected: 20)", p2.hdr.length);
    $display("Deep Copy    (p3.hdr.length): %0h (Expected: 10)", p3.hdr.length);
  end
endmodule
