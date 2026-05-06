// SystemVerilog Copy and Clone Practice

class Header;
  bit [7:0] protocol_id;
  function new(bit [7:0] id = 0);
    this.protocol_id = id;
  endfunction

  // TODO 1: Create a custom copy() function for Header that returns a new Header object
endclass

class Packet;
  bit [31:0] addr;
  Header hdr;

  function new(bit [31:0] a = 0, bit [7:0] id = 0);
    this.addr = a;
    hdr = new(id);
  endfunction

  // TODO 2: Write a custom deep copy function copy()
  // It should create a new Packet, copy 'addr', and call hdr.copy()

endclass

module test_copy;
  initial begin
    Packet p1, p2, p3;

    p1 = new(32'hAABB, 8'h11);

    // TODO 3: Perform a SHALLOW copy of p1 into p2 (using new)
    // Modify p2's addr and p2's hdr.protocol_id.
    // Observe what happens to p1.

    // TODO 4: Perform a DEEP copy of p1 into p3 (using the custom copy function)
    // Modify p3's addr and p3's hdr.protocol_id.
    // Observe what happens to p1.

  end
endmodule
