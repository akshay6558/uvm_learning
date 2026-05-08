// Phase 0: SystemVerilog Foundation Practice

class header;
  int id;

  function new(int id = 0);
    this.id = id;
  endfunction

  function header clone();
    header h = new();
    h.id = this.id;
    return h;
  endfunction
endclass

class packet;
  int data;
  header hdr; // Nested object

  function new(int d = 0, int h_id = 0);
    this.data = d;
    this.hdr = new(h_id);
  endfunction

  // TODO 1: Implement deep copy method
  // Create a new packet, copy data, and call clone() on hdr
  function packet clone();
    // Your code here
    return null;
  endfunction
endclass

module tb_top;

  initial begin
    packet p1, p2;

    p1 = new(100, 1);

    // TODO 2: Perform a SHALLOW copy of p1 into p2
    // p2 = ...

    // Change p2's header ID
    p2.hdr.id = 99;

    $display("--- SHALLOW COPY TEST ---");
    $display("p1 hdr id: %0d", p1.hdr.id); // Expected: 99 (Shared object!)
    $display("p2 hdr id: %0d", p2.hdr.id);

    // reset
    p1.hdr.id = 1;

    // TODO 3: Perform a DEEP copy of p1 into p2 using your clone() method
    // p2 = ...

    // Change p2's header ID
    p2.hdr.id = 99;

    $display("--- DEEP COPY TEST ---");
    $display("p1 hdr id: %0d", p1.hdr.id); // Expected: 1 (Separate objects!)
    $display("p2 hdr id: %0d", p2.hdr.id);
  end

endmodule
