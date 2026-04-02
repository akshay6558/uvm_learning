// SystemVerilog OOP Practice File
// Topic: Deep Copy, Shallow Copy, and Clone
// Complete the TODOs below to practice OOP concepts

class Address;
  int street_num;
  string city;

  function new(int sn = 0, string c = "");
    street_num = sn;
    city = c;
  endfunction

  // TODO 1: Implement a deep copy function for the Address class
  // function Address copy();
  // ...
  // endfunction
endclass

class Transaction;
  int id;
  int data;
  Address addr;

  function new(int i = 0, int d = 0, Address a = null);
    id = i;
    data = d;
    if (a == null)
      addr = new();
    else
      addr = a;
  endfunction

  // TODO 2: Implement a deep copy function for the Transaction class
  // Make sure to also deep copy the 'addr' object!
  // function Transaction copy();
  // ...
  // endfunction

  // TODO 3: Implement a clone function
  // Clone should create a new object of the same type and copy its contents
  // function Transaction clone();
  // ...
  // endfunction

  function void print();
    $display("Transaction ID: %0d, Data: %0d, Address: %0d %s", id, data, addr.street_num, addr.city);
  endfunction
endclass

module test_oop;
  initial begin
    Transaction t1, t2_shallow, t3_deep, t4_clone;

    // Initialize original object
    t1 = new(1, 100, new(123, "Tech City"));
    $display("Original t1:");
    t1.print();

    // TODO 4: Perform a shallow copy of t1 into t2_shallow
    // t2_shallow = ...

    // TODO 5: Modify t2_shallow.data and t2_shallow.addr.street_num
    // Observe how it affects t1 (since it's a shallow copy)

    // TODO 6: Perform a deep copy of t1 into t3_deep using your copy() function

    // TODO 7: Modify t3_deep.addr.street_num
    // Observe that t1 is NOT affected this time

    // TODO 8: Clone t1 into t4_clone using your clone() function

  end
endmodule
