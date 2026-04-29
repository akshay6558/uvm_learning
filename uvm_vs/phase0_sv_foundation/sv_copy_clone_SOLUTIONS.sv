// SystemVerilog Copy vs Clone Solutions

class header;
  int id;
endclass

class packet;
  int data;
  header hdr;

  function new();
    hdr = new();
  endfunction

  // SOLUTION 1: Deep copy function
  function void copy(packet rhs);
    if (rhs == null) return;
    this.data = rhs.data;
    // Deep copy: copy the properties of the sub-object, don't just assign the handle
    this.hdr.id = rhs.hdr.id;
  endfunction

  // SOLUTION 2: Clone function
  function packet clone();
    packet p = new();
    p.copy(this);
    return p;
  endfunction

endclass

module test_copy_clone;
  initial begin
    packet p1, p2, p3;

    p1 = new();
    p1.data = 100;
    p1.hdr.id = 5;

    // SOLUTION 3: Shallow copy
    p2 = new p1;

    // SOLUTION 4: Clone (Deep copy)
    p3 = p1.clone();

    // Modifying p1 to test copy types
    p1.data = 200;
    p1.hdr.id = 10;

    // SOLUTION 5: Display
    $display("p1: data=%0d, hdr.id=%0d", p1.data, p1.hdr.id);

    // p2 is a shallow copy. p2.hdr and p1.hdr point to the SAME object.
    $display("p2 (Shallow): data=%0d, hdr.id=%0d (Expect id to be 10)", p2.data, p2.hdr.id);

    // p3 is a deep copy (clone). p3.hdr and p1.hdr are DIFFERENT objects.
    $display("p3 (Clone): data=%0d, hdr.id=%0d (Expect id to be 5)", p3.data, p3.hdr.id);
  end
endmodule
