// Practice File: Copy and Clone Patterns
// Complete the TODOs to implement Deep Copy and Clone!

module copy_clone_practice;

  // ==========================================
  // Header Class (Nested inside Packet)
  // ==========================================
  class Header;
    bit [7:0] src_id;

    function new(bit [7:0] id = 0);
      src_id = id;
    endfunction

    // Helper function for deep copy
    function void copy(Header rhs);
      this.src_id = rhs.src_id;
    endfunction
  endclass

  // ==========================================
  // Main Packet Class
  // ==========================================
  class Packet;
    int data;
    Header hdr; // Nested object handle!

    function new(int d = 0, bit [7:0] id = 0);
      data = d;
      hdr = new(id);
    endfunction

    // TODO 1: Implement a deep copy function.
    // function void copy(Packet rhs);
    //   - Copy 'data' from rhs.data
    //   - Create a new 'hdr' object
    //   - Copy the hdr properties using hdr.copy() or direct assignment
    // endfunction


    // TODO 2: Implement a clone function.
    // virtual function Packet clone();
    //   - Create a new Packet object (e.g., Packet p = new();)
    //   - Call p.copy(this);
    //   - return p;
    // endfunction

  endclass

  // ==========================================
  // Test Block
  // ==========================================
  initial begin
    Packet p1, p2, p3;

    p1 = new(100, 8'hAA);

    // --- Shallow Copy Test ---
    p2 = new p1; // Shallow copy
    p2.data = 200;
    p2.hdr.src_id = 8'hBB;

    // Question: What is p1.hdr.src_id now? It's BB! Because shallow copy shares nested objects.
    $display("After Shallow Copy Modification:");
    $display("p1: Data=%0d, SrcID=%0h", p1.data, p1.hdr.src_id);
    $display("p2: Data=%0d, SrcID=%0h", p2.data, p2.hdr.src_id);

    // --- Clone (Deep Copy) Test ---
    // Reset p1
    p1.data = 100;
    p1.hdr.src_id = 8'hAA;

    // TODO 3: Use your clone function to create p3 as a deep copy of p1.
    // Notice you need to cast because clone returns base type (if designed for inheritance),
    // but here returning Packet is fine.

    // TODO 4: Modify p3's data to 300, and p3's hdr.src_id to 8'hCC.

    // TODO 5: Print p1 and p3 to prove that p1 was NOT modified!

  end

endmodule
