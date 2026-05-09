// Practice: Copy and Clone

class Header;
  int id;

  function void copy(Header rhs);
    // TODO: Copy the id from rhs to this
  endfunction
endclass

class Transaction;
  Header hdr;
  int data;

  function new();
    hdr = new();
  endfunction

  function void copy(Transaction rhs);
    // TODO: Perform a deep copy of rhs into this object
    // Hint: Copy the data directly, but call hdr.copy() for the header
  endfunction

  virtual function Transaction clone();
    // TODO: Allocate a new Transaction object
    // TODO: Copy 'this' object to the new object
    // TODO: Return the new object
  endfunction
endclass

module tb;
  Transaction t1, t2;
  initial begin
    t1 = new();
    t1.data = 100;
    t1.hdr.id = 1;

    // TODO: Clone t1 into t2 using the clone method (needs casting)

    // TODO: Change t2.hdr.id to 2
    // TODO: Print t1.hdr.id to verify it is STILL 1 (proving deep copy worked)
  end
endmodule
