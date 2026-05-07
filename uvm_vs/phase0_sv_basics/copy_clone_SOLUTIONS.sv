// ====================================================================
// SystemVerilog Copy & Clone - Solutions File
// ====================================================================

module copy_clone_test;

  // Inner class
  class Header;
    int length;
    function new(int l);
      length = l;
    endfunction
  endclass

  // Outer class containing a handle to the inner class
  class Packet;
    int id;
    Header hdr;

    function new(int i, int l);
      id = i;
      hdr = new(l);
    endfunction

    // Custom deep copy function
    function Packet copy();
      Packet p = new(this.id, this.hdr.length);
      return p;
    endfunction

    function void display(string name);
      $display("%s: id = %0d, hdr.length = %0d", name, id, hdr.length);
    endfunction
  endclass

  initial begin
    Packet pkt1, pkt2, pkt3;

    // Original packet
    pkt1 = new(1, 100);

    // Shallow copy
    pkt2 = new pkt1;

    // Deep copy
    pkt3 = pkt1.copy();

    $display("--- Before Modifications ---");
    pkt1.display("pkt1");
    pkt2.display("pkt2 (Shallow)");
    pkt3.display("pkt3 (Deep)");

    // Modify the shallow copy
    pkt2.id = 2;              // Does NOT affect pkt1 (value copy)
    pkt2.hdr.length = 200;    // DOES affect pkt1 (shared handle)

    $display("\n--- After modifying pkt2 (id=2, length=200) ---");
    pkt1.display("pkt1");
    pkt2.display("pkt2");
    pkt3.display("pkt3 (Deep copy - isolated)");

  end

endmodule
