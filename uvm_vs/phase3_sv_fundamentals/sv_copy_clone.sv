// sv_copy_clone.sv

module sv_copy_clone;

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

    // your copy() function here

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

    // your code here

  end

endmodule
