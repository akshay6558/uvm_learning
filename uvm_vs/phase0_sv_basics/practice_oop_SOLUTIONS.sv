// Phase 0: OOP and Data Structures Practice SOLUTIONS

// ==========================================
// Exercise 1: Basic Class and Inheritance
// ==========================================

class base_transaction;
  rand bit [31:0] addr;
  rand bit [31:0] data;

  // TODO 1: Add a virtual function called 'print' that displays addr and data.
  virtual function void print();
    $display("BASE - Addr: %0h, Data: %0h", addr, data);
  endfunction

  // TODO 2: Add a virtual function called 'copy' that takes a base_transaction handle
  // and copies its addr and data to this object.
  virtual function void copy(base_transaction rhs);
    if (rhs == null) $fatal("Cannot copy from null handle");
    this.addr = rhs.addr;
    this.data = rhs.data;
  endfunction

endclass

class extended_transaction extends base_transaction;
  rand bit write_enable;

  // TODO 3: Override the 'print' function. It should call the base class print()
  // first, then display write_enable.
  virtual function void print();
    super.print();
    $display("EXT  - Write Enable: %0b", write_enable);
  endfunction

  // TODO 4: Override the 'copy' function to include write_enable.
  virtual function void copy(base_transaction rhs);
    extended_transaction ext_rhs;
    if (!$cast(ext_rhs, rhs)) $fatal("Cast failed in copy");

    super.copy(rhs); // Copy base properties
    this.write_enable = ext_rhs.write_enable;
  endfunction

  // TODO 5: Implement a 'clone' function. It should create a new extended_transaction,
  // use the copy() function to duplicate properties, and return the new handle.
  virtual function base_transaction clone();
    extended_transaction c = new();
    c.copy(this);
    return c;
  endfunction

endclass

// ==========================================
// Exercise 2: Polymorphism Test
// ==========================================
module test_oop;
  initial begin
    base_transaction b_tr;
    extended_transaction e_tr, cloned_tr;

    // TODO 6: Create an instance of extended_transaction, assign it to e_tr,
    // randomize it, and call its print() method.
    e_tr = new();
    assert(e_tr.randomize());
    $display("--- Original e_tr Print ---");
    e_tr.print();

    // TODO 7: Assign e_tr to b_tr. Call b_tr.print(). Which print executes?
    b_tr = e_tr;
    $display("--- Base Handle (b_tr) Print ---");
    b_tr.print(); // Executes extended_transaction::print() because it is virtual

    // TODO 8: Clone e_tr into cloned_tr using the clone() method.
    // Call cloned_tr.print() to verify the deep copy.
    if (!$cast(cloned_tr, e_tr.clone())) $fatal("Cast failed after clone");
    $display("--- Cloned Handle (cloned_tr) Print ---");
    cloned_tr.print();

  end
endmodule
