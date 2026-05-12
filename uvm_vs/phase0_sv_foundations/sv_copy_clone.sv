// Practice File: SystemVerilog Copy and Clone

// ==========================================
// Inner Class Definition
// ==========================================
class header;
  rand bit [3:0] id;

  function new(bit [3:0] id = 0);
    this.id = id;
  endfunction

  // TODO 1: Implement a custom `copy` function that takes a header object
  // and copies its properties to `this`.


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

  // TODO 2: Implement a custom `copy` function for deep copying.
  // It needs to copy `payload` and also deep copy the `hdr` object.


  // TODO 3: Implement a `clone` function.
  // It should create a new packet object, call `copy` on it, and return it.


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

    // TODO 4: Use your `clone` function to deep copy pkt1 into pkt3.
    // pkt3 = ...

    // Modify original
    pkt1.payload = 8'hBB;
    pkt1.hdr.id = 4'h2;

    $display("PKT1: Payload=%0h, Header ID=%0h", pkt1.payload, pkt1.hdr.id);
    $display("PKT2 (Shallow): Payload=%0h, Header ID=%0h", pkt2.payload, pkt2.hdr.id); // Notice the header ID changed!
    // $display("PKT3 (Deep/Clone): Payload=%0h, Header ID=%0h", pkt3.payload, pkt3.hdr.id); // Should be AA and 1
  end
endmodule
