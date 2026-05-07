// ====================================================================
// SystemVerilog Copy & Clone - Practice File
// ====================================================================
// Goal: Understand object handles, shallow copy, and deep copy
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

    // TODO 1: Implement a custom deep copy function 'copy'
    // It should return a new Packet object with copied values,
    // including a new Header object.
    function Packet copy();
      // ... your code here ...
    endfunction

    function void display(string name);
      $display("%s: id = %0d, hdr.length = %0d", name, id, hdr.length);
    endfunction
  endclass

  initial begin
    // TODO 2: Declare handles for pkt1, pkt2 (shallow), pkt3 (deep)

    // TODO 3: Instantiate pkt1 with id=1, length=100

    // TODO 4: Perform a Shallow Copy from pkt1 to pkt2 using the 'new' operator

    // TODO 5: Perform a Deep Copy from pkt1 to pkt3 using the custom 'copy' method

    // TODO 6: Modify pkt2's id and pkt2's hdr.length
    // Change pkt2.id to 2. Change pkt2.hdr.length to 200.

    // TODO 7: Display all three packets. Observe how hdr.length changed in pkt1
    // because of the shallow copy (shared handle), but id did not.
    // Also observe pkt3 remains unchanged.

  end

endmodule
