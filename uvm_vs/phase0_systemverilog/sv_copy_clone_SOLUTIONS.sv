// Solution File: SV Copy and Clone

class Config;
  int id;
endclass

class Transaction;
  int addr;
  Config cfg;

  function new();
    cfg = new();
  endfunction

  // ---------------------------------------------------------
  // TODO 1: Implement a custom copy() function for Deep Copy
  // ---------------------------------------------------------
  function Transaction copy();
    Transaction t = new();
    t.addr = this.addr;
    t.cfg.id = this.cfg.id; // Deep copy: copying values, not handles
    return t;
  endfunction
endclass

module tb_copy_clone_SOLUTIONS;

  initial begin
    // ---------------------------------------------------------
    // TODO 2: Test Shallow vs Deep Copy
    // ---------------------------------------------------------
    Transaction obj1 = new();
    Transaction obj2;
    Transaction obj3;

    obj1.addr = 10;
    obj1.cfg.id = 1;

    // Shallow Copy
    obj2 = new obj1;

    // Deep Copy
    obj3 = obj1.copy();

    // Modify shallow copy
    obj2.cfg.id = 2;
    $display("After Shallow Copy Modification: obj1.cfg.id = %0d (Expected 2, because handle is shared)", obj1.cfg.id);

    // Modify deep copy
    obj3.cfg.id = 3;
    $display("After Deep Copy Modification: obj1.cfg.id = %0d (Expected 2, because deep copy has its own handle)", obj1.cfg.id);
  end

endmodule
