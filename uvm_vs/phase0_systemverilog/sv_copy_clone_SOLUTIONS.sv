// sv_copy_clone_SOLUTIONS.sv
// Solution File: Copy and Clone (Deep vs Shallow)

module test_copy_clone;

  class Address;
    int addr_val;
    function new(int a);
      addr_val = a;
    endfunction
  endclass

  class Transaction;
    int data;
    Address addr_obj;

    function new(int d, int a);
      data = d;
      addr_obj = new(a);
    endfunction

    // Solution 1
    function void copy(Transaction rhs);
      if (rhs == null) return;
      this.data = rhs.data;
      // DEEP COPY: Allocate new memory for the nested object, then copy values
      this.addr_obj = new(rhs.addr_obj.addr_val);
    endfunction

    // Solution 2
    function Transaction clone();
      Transaction t = new(0,0); // Dummy initial values
      t.copy(this);
      return t;
    endfunction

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
    // Solution 3
    t2_shallow = new t1;

    // Solution 4
    t2_shallow.addr_obj.addr_val = 99;
    // What happens to t1's address? Answer: It also changes to 99!
    // They both point to the same Address object in memory.


    // ==========================================
    // Deep Copy & Clone
    // ==========================================
    // Restore t1 for the test
    t1.addr_obj.addr_val = 10;

    // Solution 5
    t3_deep = t1.clone();

    // Solution 6
    t3_deep.addr_obj.addr_val = 55;
    // Does t1's address change now? Answer: No!
    // They point to different Address objects in memory.

  end

endmodule
