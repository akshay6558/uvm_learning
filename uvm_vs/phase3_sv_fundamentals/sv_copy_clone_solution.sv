// sv_copy_clone_solution.sv

module sv_copy_clone_solution;

  // ==========================================
  // DO NOT MODIFY THIS CLASS
  // ==========================================
  class header;
    int id;

    function new(int id_val);
      id = id_val;
    endfunction

    // Provide a copy method for the nested object
    function header copy();
      header h = new(this.id);
      return h;
    endfunction
  endclass

  // ==========================================
  // TODO 1: Implement a custom deep copy method
  // - In the 'packet' class, create a function named 'copy()' that returns a 'packet' object.
  // - Inside 'copy()', create a new 'packet' object.
  // - Copy the primitive 'data' property.
  // - Call the 'copy()' method on the 'hdr' object to deeply copy it.
  // - Return the new 'packet' object.
  // ==========================================
  class packet;
    int data;
    header hdr;

    function new(int d, int id);
      data = d;
      hdr = new(id);
    endfunction

    // Custom deep copy method
    function packet copy();
      packet p = new(this.data, this.hdr.id); // Or use default constructor and assign manually

      // The crucial step: recursively calling copy on the nested handle
      p.hdr = this.hdr.copy();

      return p;
    endfunction

  endclass

  initial begin
    packet pkt1, pkt_shallow, pkt_deep;

    pkt1 = new(100, 1);

    // ==========================================
    // TODO 2: Test Shallow vs Deep Copy
    // - Perform a shallow copy of 'pkt1' into 'pkt_shallow' using the 'new' operator.
    // - Perform a deep copy of 'pkt1' into 'pkt_deep' using your custom 'copy()' method.
    // - Change the 'hdr.id' of 'pkt1' to 999.
    // - Print the 'hdr.id' of all three packets.
    // - Observe that 'pkt_shallow' was affected by the change to 'pkt1', while 'pkt_deep' was not.
    // ==========================================

    // Shallow copy (copies primitives, but only copies the handle of nested objects)
    pkt_shallow = new pkt1;

    // Deep copy (creates entirely new copies of all objects)
    pkt_deep = pkt1.copy();

    // Modify the original's nested object
    pkt1.hdr.id = 999;

    // Print the results
    $display("pkt1.hdr.id = %0d", pkt1.hdr.id);
    $display("pkt_shallow.hdr.id = %0d (Notice it changed!)", pkt_shallow.hdr.id);
    $display("pkt_deep.hdr.id = %0d (Notice it stayed the same!)", pkt_deep.hdr.id);

  end

endmodule