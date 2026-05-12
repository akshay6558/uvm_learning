// Solution File: SystemVerilog Copy and Clone

// ==========================================
// Inner Class Definition
// ==========================================
class header;
  rand bit [3:0] id;

  function new(bit [3:0] id = 0);
    this.id = id;
  endfunction

  // SOLUTION 1: Custom copy
  function void copy(header rhs);
    if (rhs == null) return;
    this.id = rhs.id;
  endfunction

endclass

// ==========================================
// Main Class Definition
// ==========================================
class packet;
  rand bit [7:0] payload;
  header hdr;

  function new(bit [7:0] p = 0, bit [3:0] id = 0);
    payload = p;
    hdr = new(id);
  endfunction

  // SOLUTION 2: Custom deep copy
  function void copy(packet rhs);
    if (rhs == null) return;
    this.payload = rhs.payload;
    this.hdr.copy(rhs.hdr); // Deep copy inner object
  endfunction

  // SOLUTION 3: Clone function
  function packet clone();
    packet tmp = new();
    tmp.copy(this);
    return tmp;
  endfunction

endclass

// ==========================================
// Test Module
// ==========================================
module test_copy_clone;
  initial begin
    packet pkt1, pkt2, pkt3;

    $display("--- Testing Copy and Clone ---");

    pkt1 = new(8'hAA, 4'h1);

    // Shallow Copy
    pkt2 = new pkt1;

    // SOLUTION 4: Use clone
    pkt3 = pkt1.clone();

    // Modify original
    pkt1.payload = 8'hBB;
    pkt1.hdr.id = 4'h2;

    $display("PKT1: Payload=%0h, Header ID=%0h", pkt1.payload, pkt1.hdr.id);
    $display("PKT2 (Shallow): Payload=%0h, Header ID=%0h", pkt2.payload, pkt2.hdr.id);
    $display("PKT3 (Deep/Clone): Payload=%0h, Header ID=%0h", pkt3.payload, pkt3.hdr.id);
  end
endmodule
