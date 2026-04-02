// SystemVerilog OOP Solution File
// Topic: Deep Copy, Shallow Copy, and Clone

class Address;
  int street_num;
  string city;

  function new(int sn = 0, string c = "");
    street_num = sn;
    city = c;
  endfunction

  // Solution 1: Implement a deep copy function for the Address class
  function Address copy();
    Address addr_copy = new();
    addr_copy.street_num = this.street_num;
    addr_copy.city = this.city;
    return addr_copy;
  endfunction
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

  // Solution 2: Implement a deep copy function for the Transaction class
  function Transaction copy();
    Transaction txn_copy = new();
    txn_copy.id = this.id;
    txn_copy.data = this.data;
    // Deep copy the internal object
    txn_copy.addr = this.addr.copy();
    return txn_copy;
  endfunction

  // Solution 3: Implement a clone function
  function Transaction clone();
    Transaction cloned_obj = this.copy();
    return cloned_obj;
  endfunction

  function void print(string name = "Transaction");
    $display("%s -> ID: %0d, Data: %0d, Address: %0d %s", name, id, data, addr.street_num, addr.city);
  endfunction
endclass

module test_oop;
  initial begin
    Transaction t1, t2_shallow, t3_deep, t4_clone;

    // Initialize original object
    t1 = new(1, 100, new(123, "Tech City"));
    $display("--- Original Setup ---");
    t1.print("t1");

    // Solution 4: Perform a shallow copy of t1 into t2_shallow
    t2_shallow = new t1; // Shallow copy syntax in SV

    // Solution 5: Modify t2_shallow
    $display("\n--- After Shallow Copy & Modify ---");
    t2_shallow.data = 200;           // Only affects t2
    t2_shallow.addr.street_num = 456; // Affects BOTH t1 and t2 (shared handle)
    t1.print("t1 (note addr changed)");
    t2_shallow.print("t2_shallow");

    // Reset t1 address for next test
    t1.addr.street_num = 123;

    // Solution 6: Perform a deep copy
    $display("\n--- After Deep Copy & Modify ---");
    t3_deep = t1.copy();

    // Solution 7: Modify deep copy
    t3_deep.data = 300;
    t3_deep.addr.street_num = 789; // Only affects t3_deep now

    t1.print("t1 (remains unchanged)");
    t3_deep.print("t3_deep");

    // Solution 8: Clone t1
    $display("\n--- After Clone ---");
    t4_clone = t1.clone();
    t4_clone.print("t4_clone");

  end
endmodule
