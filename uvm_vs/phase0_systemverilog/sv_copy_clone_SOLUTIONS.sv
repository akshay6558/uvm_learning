// SystemVerilog Copy & Clone Solutions

class packet;
  rand bit [7:0] header;
  rand bit [31:0] payload;

  // SOLUTION 1: Implement a custom 'copy' method
  virtual function packet copy(packet target = null);
    if (target == null) begin
      target = new();
    end
    target.header = this.header;
    target.payload = this.payload;
    return target;
  endfunction

  // SOLUTION 2: Implement a custom 'clone' method
  virtual function packet clone();
    packet cloned_pkt;
    cloned_pkt = this.copy();
    return cloned_pkt;
  endfunction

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
    // SOLUTION 3: Perform a shallow copy of p1 into p2
    p2 = new p1;

    p2.print("p2 (Shallow Copy)");

    // Modify p1 to show it doesn't affect the shallow copy (for non-object properties)
    p1.header = 8'hFF;
    p1.print("p1 (Modified)");
    p2.print("p2 (After p1 modification)");

    // --- Deep Copy/Clone ---
    // SOLUTION 4: Use the implemented clone() method to create p3 from p1
    p3 = p1.clone();

    p3.print("p3 (Cloned from modified p1)");

    $display("Test finished.");
  end
endmodule
