// sv_copy_clone.sv
// Practice File: Copy and Clone (Deep vs Shallow)

module test_copy_clone;

  class Address;
    int addr_val;
    function new(int a);
      addr_val = a;
    endfunction
  endclass

  class Transaction;
    int data;
    Address addr_obj; // Handle to another object

    function new(int d, int a);
      data = d;
      addr_obj = new(a);
    endfunction

    // TODO 1: Implement a deep copy function
    // function void copy(Transaction rhs);
    // ...
    // endfunction

    // TODO 2: Implement a clone function that uses copy()
    // function Transaction clone();
    // ...
    // endfunction

    function void display(string name);
      $display("%s: Data=%0d, Addr=%0d", name, data, addr_obj.addr_val);
    endfunction
  endclass

  initial begin
    Transaction t1, t2_shallow, t3_deep;

    t1 = new(100, 10);

    // ==========================================
    // Shallow Copy
    // ==========================================
    // TODO 3: Perform a shallow copy of t1 to t2_shallow
    // t2_shallow = new t1;

    // TODO 4: Change t2_shallow.addr_obj.addr_val to 99.
    // What happens to t1's address? (Write answer in comment: _________)


    // ==========================================
    // Deep Copy & Clone
    // ==========================================
    // TODO 5: Use your clone() method to create t3_deep from t1.

    // TODO 6: Change t3_deep.addr_obj.addr_val to 55.
    // Does t1's address change now? (Write answer in comment: _________)

  end

endmodule
