// SOLUTIONS: SystemVerilog Copy vs Clone

class header;
  int id;

  // Good practice: provide copy at every level
  function void copy(header rhs);
    this.id = rhs.id;
  endfunction
endclass

class transaction;
  int data;
  header hdr;

  function new();
    hdr = new();
  endfunction

  // TODO 1: Implement a custom 'copy' function that performs a DEEP copy.
  function void copy(transaction rhs);
    this.data = rhs.data;
    // Deep copy the nested object
    this.hdr.copy(rhs.hdr);
    // Alternative: this.hdr.id = rhs.hdr.id;
  endfunction

endclass

module test_copy;
  initial begin
    transaction t1, t2, t3;

    // Initialize t1
    t1 = new();
    t1.data = 100;
    t1.hdr.id = 5;

    // TODO 2: Perform a SHALLOW copy of t1 to t2
    t2 = new t1;

    // TODO 3: Perform a DEEP copy of t1 to t3
    t3 = new();
    t3.copy(t1);

    // Modify the original object
    $display("--- Modifying Original (t1) ---");
    t1.data = 999;
    t1.hdr.id = 10;

    // TODO 4: Add $display statements
    $display("t1: data=%0d, hdr.id=%0d", t1.data, t1.hdr.id);
    $display("t2 (Shallow): data=%0d, hdr.id=%0d", t2.data, t2.hdr.id); // hdr.id is 10!
    $display("t3 (Deep): data=%0d, hdr.id=%0d", t3.data, t3.hdr.id);       // hdr.id is 5!

  end
endmodule
