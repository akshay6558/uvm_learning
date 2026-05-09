// SOLUTIONS: Copy and Clone

class Header;
  int id;

  function void copy(Header rhs);
    this.id = rhs.id;
  endfunction
endclass

class Transaction;
  Header hdr;
  int data;

  function new();
    hdr = new();
  endfunction

  function void copy(Transaction rhs);
    this.data = rhs.data;
    this.hdr.copy(rhs.hdr); // Deep copy
  endfunction

  virtual function Transaction clone();
    Transaction t = new();
    t.copy(this);
    return t;
  endfunction
endclass

module tb;
  Transaction t1, t2;
  initial begin
    t1 = new();
    t1.data = 100;
    t1.hdr.id = 1;

    // Clone t1 into t2
    t2 = t1.clone();

    // Modify t2
    t2.hdr.id = 2;
    t2.data = 200;

    // Verify Deep Copy
    $display("t1: data=%0d, id=%0d", t1.data, t1.hdr.id); // Should be 100, 1
    $display("t2: data=%0d, id=%0d", t2.data, t2.hdr.id); // Should be 200, 2
  end
endmodule
