// sv_copy_clone_SOLUTIONS.sv
// Solution file for SystemVerilog Copy and Clone concepts

class Header;
  int id;
  function new(int id=0);
    this.id = id;
  endfunction

  // TODO 1: Implement a deep copy function for Header
  function void copy(Header rhs);
    this.id = rhs.id;
  endfunction
endclass

class Packet;
  int length;
  Header hdr;

  function new();
    hdr = new();
  endfunction

  // TODO 2: Implement a deep copy function for Packet
  function void copy(Packet rhs);
    this.length = rhs.length;
    // Recursively copy the inner object
    this.hdr.copy(rhs.hdr);
  endfunction

  // TODO 3: Implement a clone function
  virtual function Packet clone();
    Packet p = new();
    p.copy(this);
    return p;
  endfunction
endclass

module tb;
  initial begin
    Packet p1, p2;

    p1 = new();
    p1.length = 10;
    p1.hdr.id = 55;

    // TODO 4: Use the clone() method to duplicate p1 into p2
    p2 = p1.clone();

    // TODO 5: Change p2.hdr.id to 99 and display both p1.hdr.id and p2.hdr.id
    // to verify that a deep copy was successful (p1's id should remain 55).
    p2.hdr.id = 99;

    $display("p1.hdr.id = %0d", p1.hdr.id); // Should be 55
    $display("p2.hdr.id = %0d", p2.hdr.id); // Should be 99
  end
endmodule
