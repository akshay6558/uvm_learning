// SystemVerilog Copy and Clone - SOLUTIONS

class Header;
  bit [7:0] protocol_id;
  function new(bit [7:0] id = 0);
    this.protocol_id = id;
  endfunction

  // TODO 1: Header copy
  function Header copy();
    Header h = new();
    h.protocol_id = this.protocol_id;
    return h;
  endfunction
endclass

class Packet;
  bit [31:0] addr;
  Header hdr;

  function new(bit [31:0] a = 0, bit [7:0] id = 0);
    this.addr = a;
    hdr = new(id);
  endfunction

  // TODO 2: Packet deep copy
  function Packet copy();
    Packet p = new();
    p.addr = this.addr;
    p.hdr = this.hdr.copy(); // Deep copy inner object
    return p;
  endfunction
endclass

module test_copy;
  initial begin
    Packet p1, p2, p3;

    p1 = new(32'hAABB, 8'h11);

    // TODO 3: Shallow copy
    p2 = new p1;
    p2.addr = 32'hCCDD;
    p2.hdr.protocol_id = 8'h22;

    $display("--- After Shallow Copy & Modify ---");
    $display("P1: Addr=%0h, ID=%0h", p1.addr, p1.hdr.protocol_id); // Addr unchanged, ID changed!
    $display("P2: Addr=%0h, ID=%0h", p2.addr, p2.hdr.protocol_id);

    // Reset p1
    p1 = new(32'hAABB, 8'h11);

    // TODO 4: Deep copy
    p3 = p1.copy();
    p3.addr = 32'hEEFF;
    p3.hdr.protocol_id = 8'h33;

    $display("\n--- After Deep Copy & Modify ---");
    $display("P1: Addr=%0h, ID=%0h", p1.addr, p1.hdr.protocol_id); // Both unchanged!
    $display("P3: Addr=%0h, ID=%0h", p3.addr, p3.hdr.protocol_id);
  end
endmodule
