// SV Copy/Clone Solution
// Goal: Understand Shallow vs Deep Copy in nested objects

class Header;
  // TODO 1: Add a string property named `protocol`
  string protocol;

  // TODO 2: Create a function `copy()` that copies properties from another Header object
  function void copy(Header h);
    this.protocol = h.protocol;
  endfunction
endclass

class Packet;
  // TODO 3: Add an int property named `id` and a Header handle named `hdr`
  int id;
  Header hdr;

  // Constructor to initialize nested objects
  function new();
    // TODO 4: Instantiate the `hdr` object
    hdr = new();
  endfunction

  // Custom Deep Copy method
  function void copy(Packet p);
    // TODO 5: Copy `id` from `p`
    this.id = p.id;

    // TODO 6: Deep copy `hdr` from `p` (create a new Header object and copy properties)
    this.hdr = new();
    this.hdr.copy(p.hdr);
  endfunction

  // Custom Clone method
  function Packet clone();
    // TODO 7: Create a new Packet object, call `copy(this)`, and return it.
    Packet p_new = new();
    p_new.copy(this);
    return p_new;
  endfunction

endclass

module testbench;
  initial begin
    // Setup Original Packet
    Packet p1 = new();
    p1.id = 1;
    p1.hdr.protocol = "AXI";

    // Test 1: Handle Assignment
    Packet p2;
    p2 = p1; // Handle copy (points to same object)
    p2.id = 2; // Changes p1 as well
    $display("Test 1: Handle Assignment (Expect Both 2)");
    $display("p1.id: %0d, p2.id: %0d\n", p1.id, p2.id);

    // Reset for next test
    p1.id = 1;

    // Test 2: Shallow Copy
    Packet p3;
    p3 = new p1; // Shallow copy
    p3.id = 3; // Modifies only p3.id
    p3.hdr.protocol = "AHB"; // Modifies shared nested object!
    $display("Test 2: Shallow Copy (Expect IDs 1 and 3, but both AHB for protocol)");
    $display("p1.id: %0d, p1.protocol: %s", p1.id, p1.hdr.protocol);
    $display("p3.id: %0d, p3.protocol: %s\n", p3.id, p3.hdr.protocol);

    // Reset for next test
    p1.hdr.protocol = "AXI";

    // Test 3: Deep Copy/Clone
    Packet p4;
    p4 = p1.clone(); // Deep copy via clone
    p4.id = 4;
    p4.hdr.protocol = "APB"; // Modifies only p4's nested object!
    $display("Test 3: Deep Copy/Clone (Expect IDs 1 and 4, protocols AXI and APB)");
    $display("p1.id: %0d, p1.protocol: %s", p1.id, p1.hdr.protocol);
    $display("p4.id: %0d, p4.protocol: %s\n", p4.id, p4.hdr.protocol);

  end
endmodule
