// SV Copy/Clone Practice
// Goal: Understand Shallow vs Deep Copy in nested objects

class Header;
  // TODO 1: Add a string property named `protocol`

  // TODO 2: Create a function `copy()` that copies properties from another Header object

endclass

class Packet;
  // TODO 3: Add an int property named `id` and a Header handle named `hdr`

  // Constructor to initialize nested objects
  function new();
    // TODO 4: Instantiate the `hdr` object
  endfunction

  // Custom Deep Copy method
  function void copy(Packet p);
    // TODO 5: Copy `id` from `p`

    // TODO 6: Deep copy `hdr` from `p` (create a new Header object and copy properties)

  endfunction

  // Custom Clone method
  function Packet clone();
    // TODO 7: Create a new Packet object, call `copy(this)`, and return it.

  endfunction

endclass

module testbench;
  initial begin
    // Setup Original Packet
    Packet p1 = new();
    p1.id = 1;
    p1.hdr.protocol = "AXI";

    // Test 1: Handle Assignment
    // TODO 8: Declare `Packet p2`, assign `p2 = p1`. Change `p2.id` to 2. Print `p1.id` and `p2.id`. What do you see?


    // Test 2: Shallow Copy
    // TODO 9: Revert `p1.id` to 1. Declare `Packet p3`, assign `p3 = new p1;`. Change `p3.hdr.protocol` to "AHB". Print both protocols. What do you see?


    // Test 3: Deep Copy/Clone
    // TODO 10: Revert `p1.hdr.protocol` to "AXI". Declare `Packet p4`, assign `p4 = p1.clone();`. Change `p4.hdr.protocol` to "APB". Print both protocols. What do you see?


  end
endmodule
