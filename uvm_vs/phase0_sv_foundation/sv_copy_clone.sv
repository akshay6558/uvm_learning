// SystemVerilog Copy vs Clone Practice

class header;
  int id;
endclass

class packet;
  int data;
  header hdr;

  function new();
    hdr = new();
  endfunction

  // TODO 1: Implement a custom 'copy' function for deep copy
  // It should take a 'packet' argument and copy its contents.


  // TODO 2: Implement a 'clone' function
  // It should create a new packet, copy this object to it, and return it.

endclass

module test_copy_clone;
  initial begin
    packet p1, p2, p3;

    p1 = new();
    p1.data = 100;
    p1.hdr.id = 5;

    // TODO 3: Perform a shallow copy of p1 into p2 (p2 = new p1)


    // TODO 4: Perform a deep copy (clone) of p1 into p3 using the clone() method


    // Modifying p1 to test copy types
    p1.data = 200;
    p1.hdr.id = 10;

    // TODO 5: Display p2.hdr.id and p3.hdr.id
    // Observe if they reflect p1's changes

  end
endmodule
