// SystemVerilog Copy & Clone Practice

class packet;
  rand bit [7:0] header;
  rand bit [31:0] payload;

  // TODO 1: Implement a custom 'copy' method
  // - It should take an object of type 'packet' as an argument (target)
  // - If the target is null, create a new object
  // - Copy the 'header' and 'payload' values from this object to the target
  // - Return the target object

  // TODO 2: Implement a custom 'clone' method
  // - Create a new packet handle
  // - Call the 'copy' method to duplicate this object into the new handle
  // - Return the new handle

  function void print(string name);
    $display("%s: header=0x%0h, payload=0x%0h", name, header, payload);
  endfunction
endclass

module test_copy_clone;
  initial begin
    packet p1, p2, p3;

    // Create and randomize original packet
    p1 = new();
    assert(p1.randomize());
    p1.print("p1 (Original)");

    // --- Shallow Copy ---
    // TODO 3: Perform a shallow copy of p1 into p2
    // p2 = ...

    // p2.print("p2 (Shallow Copy)");

    // Modify p1 to show it doesn't affect the shallow copy (for non-object properties)
    // p1.header = 8'hFF;
    // p1.print("p1 (Modified)");
    // p2.print("p2 (After p1 modification)");

    // --- Deep Copy/Clone ---
    // TODO 4: Use the implemented clone() method to create p3 from p1
    // p3 = ...

    // p3.print("p3 (Cloned from p1)");

    $display("Test finished.");
  end
endmodule
