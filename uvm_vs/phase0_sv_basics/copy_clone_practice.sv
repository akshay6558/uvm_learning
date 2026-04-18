// Practice: SystemVerilog Copy vs Clone

class Header;
  bit [7:0] length;
endclass

class Packet;
  bit [31:0] addr;
  Header hdr;

  function new();
    hdr = new();
  endfunction

  // TODO 1: Implement a custom deep copy function named 'copy'
  // It should take a 'Packet' argument as input.
  // It should copy 'addr' and deeply copy the 'hdr' object.

endclass

module test_copy;
  initial begin
    Packet p1, p2, p3;

    p1 = new();
    p1.addr = 32'h100;
    p1.hdr.length = 8'h10;

    // TODO 2: Perform a shallow copy of p1 into p2


    // TODO 3: Perform a deep copy of p1 into p3 using your copy() function
    p3 = new();


    // Changing p1 to see effects
    p1.addr = 32'h200;
    p1.hdr.length = 8'h20;

    // TODO 4: What will p2.hdr.length be? What will p3.hdr.length be?
    // Add display statements to verify.

  end
endmodule
