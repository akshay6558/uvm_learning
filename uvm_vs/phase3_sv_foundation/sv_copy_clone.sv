// sv_copy_clone.sv
// Practice file for SystemVerilog Copy and Clone concepts

class Header;
  int id;
  function new(int id=0);
    this.id = id;
  endfunction

  // TODO 1: Implement a deep copy function for Header
  // function void copy(Header rhs); ...

endclass

class Packet;
  int length;
  Header hdr;

  function new();
    hdr = new();
  endfunction

  // TODO 2: Implement a deep copy function for Packet
  // It should copy the length property and recursively copy the hdr object.
  // function void copy(Packet rhs); ...

  // TODO 3: Implement a clone function
  // It should allocate a new Packet, call copy(), and return the new handle.
  // virtual function Packet clone(); ...

endclass

module tb;
  initial begin
    Packet p1, p2;

    p1 = new();
    p1.length = 10;
    p1.hdr.id = 55;

    // TODO 4: Use the clone() method to duplicate p1 into p2


    // TODO 5: Change p2.hdr.id to 99 and display both p1.hdr.id and p2.hdr.id
    // to verify that a deep copy was successful (p1's id should remain 55).

  end
endmodule
