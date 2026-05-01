// SystemVerilog Copy vs Clone Solutions

class header;
  int id;
  function new(int i=0);
    id = i;
  endfunction

  // TODO 1: Implement deep copy for header
  function void copy(header h);
    this.id = h.id;
  endfunction
endclass

class transaction;
  int data;
  header hdr; // Object inside object (requires deep copy)

  function new(int d=0, int i=0);
    data = d;
    hdr = new(i);
  endfunction

  // TODO 2: Implement deep copy() method
  function void copy(transaction rhs);
    this.data = rhs.data;
    // Deep copy the object handle!
    this.hdr.copy(rhs.hdr);
  endfunction

  // TODO 3: Implement clone() method
  function transaction clone();
    transaction t = new(); // Create new
    t.copy(this);          // Copy contents
    return t;              // Return handle
  endfunction

  function void display();
    $display("Data: %0d, Header ID: %0d", data, hdr.id);
  endfunction
endclass

module test;
  transaction t1, t2; // Shallow copy test
  transaction t3, t4; // Deep copy test

  initial begin
    // Shallow copy issue
    t1 = new(10, 1);
    // TODO 4: Perform a shallow copy of t1 to t2
    t2 = new t1;

    // Modify t2's header
    t2.hdr.id = 99;
    $display("--- Shallow Copy ---");
    t1.display(); // Notice t1's header also changes!


    // Deep copy / Clone
    t3 = new(20, 2);
    // TODO 5: Use your clone() method to deep copy t3 to t4
    t4 = t3.clone();

    // Modify t4's header
    t4.hdr.id = 88;
    $display("--- Deep Copy ---");
    t3.display(); // t3's header should remain 2!
    t4.display();
  end
endmodule