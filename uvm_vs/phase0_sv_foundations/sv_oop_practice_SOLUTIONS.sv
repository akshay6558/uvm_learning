// sv_oop_practice_SOLUTIONS.sv

// ==========================================
// OOP Practice - SOLUTIONS
// ==========================================

// TODO 1: Create a base class named `transaction`
class transaction;
  int id;
  int data;

  virtual function void print();
    $display("Base Transaction - ID: %0d, Data: %0d", id, data);
  endfunction
endclass

// TODO 2: Create a derived class `extended_transaction` extending from `transaction`
class extended_transaction extends transaction;
  int address;

  virtual function void print();
    $display("Extended Transaction - ID: %0d, Data: %0d, Address: %0d", id, data, address);
  endfunction
endclass

// TODO 3: Create a module `test_oop`
module test_oop;
  initial begin
    transaction base_tr;
    extended_transaction ext_tr;

    // Create an object of `extended_transaction`
    ext_tr = new();

    // Assign values
    ext_tr.id = 1;
    ext_tr.data = 100;
    ext_tr.address = 32'hAABB;

    // Assign the extended class handle to the base class handle (polymorphism)
    base_tr = ext_tr;

    // Call `print()` using the base class handle
    // Because print() is virtual, the derived class's print() will be executed.
    base_tr.print();
  end
endmodule
