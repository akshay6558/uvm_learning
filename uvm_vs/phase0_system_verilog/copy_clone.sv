// SystemVerilog Copy vs Clone Practice

class header;
  int id;
  function new(int i=0);
    id = i;
  endfunction

  // TODO 1: Implement deep copy for header
  function void copy(header h);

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
  // It should copy 'data' and call hdr.copy()
  function void copy(transaction rhs);

  endfunction

  // TODO 3: Implement clone() method
  // It should create a new transaction, call copy() on it, and return it
  function transaction clone();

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

    // Modify t2's header
    t2.hdr.id = 99;
    $display("--- Shallow Copy ---");
    t1.display(); // Notice t1's header also changes!


    // Deep copy / Clone
    t3 = new(20, 2);
    // TODO 5: Use your clone() method to deep copy t3 to t4

    // Modify t4's header
    t4.hdr.id = 88;
    $display("--- Deep Copy ---");
    t3.display(); // t3's header should remain 2!
    t4.display();
  end
endmodule