// SOLUTION: Copy and Clone Patterns

module copy_clone_practice;

  // ==========================================
  // Header Class
  // ==========================================
  class Header;
    bit [7:0] src_id;

    function new(bit [7:0] id = 0);
      src_id = id;
    endfunction

    function void copy(Header rhs);
      this.src_id = rhs.src_id;
    endfunction
  endclass

  // ==========================================
  // Main Packet Class
  // ==========================================
  class Packet;
    int data;
    Header hdr;

    function new(int d = 0, bit [7:0] id = 0);
      data = d;
      hdr = new(id);
    endfunction

    // TODO 1 SOLUTION:
    function void copy(Packet rhs);
      this.data = rhs.data;
      this.hdr = new();          // Allocate new nested object
      this.hdr.copy(rhs.hdr);    // Copy contents
    endfunction

    // TODO 2 SOLUTION:
    virtual function Packet clone();
      Packet p = new();
      p.copy(this);
      return p;
    endfunction

  endclass

  // ==========================================
  // Test Block
  // ==========================================
  initial begin
    Packet p1, p2, p3;

    p1 = new(100, 8'hAA);

    // --- Shallow Copy Test ---
    p2 = new p1;
    p2.data = 200;
    p2.hdr.src_id = 8'hBB;

    $display("After Shallow Copy Modification:");
    $display("p1: Data=%0d, SrcID=%0h", p1.data, p1.hdr.src_id);
    $display("p2: Data=%0d, SrcID=%0h", p2.data, p2.hdr.src_id);

    // --- Clone (Deep Copy) Test ---
    p1.data = 100;
    p1.hdr.src_id = 8'hAA;

    // TODO 3 SOLUTION:
    p3 = p1.clone();

    // TODO 4 SOLUTION:
    p3.data = 300;
    p3.hdr.src_id = 8'hCC;

    // TODO 5 SOLUTION:
    $display("\nAfter Clone (Deep Copy) Modification:");
    $display("p1: Data=%0d, SrcID=%0h", p1.data, p1.hdr.src_id);
    $display("p3: Data=%0d, SrcID=%0h", p3.data, p3.hdr.src_id);
    // Notice p1 remains untouched!
  end

endmodule
