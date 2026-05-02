// SOLUTION: Shallow vs Deep Copy & Clone

class payload;
  rand int data;
endclass

class transaction;
  rand int id;
  payload pl;

  function new();
    pl = new();
  endfunction

  // Custom deep copy function
  function void copy(transaction rhs);
    if (rhs == null) return;
    this.id = rhs.id;
    // Deep copy the payload object by copying its properties manually
    // Alternatively, 'payload' could have its own copy() method.
    this.pl.data = rhs.pl.data;
  endfunction

  // Virtual clone method (Returns an object handle, usually of base type UVM object.
  // Here we use the class type directly for simplicity).
  virtual function transaction clone();
    transaction t = new();
    t.copy(this);
    return t;
  endfunction
endclass

module test_copy_clone;
  initial begin
    transaction tr1, tr2, tr3;

    tr1 = new();
    tr1.id = 10;
    tr1.pl.data = 100;

    // Shallow copy
    tr2 = new tr1;

    // Deep clone
    // If clone() returned a base class, we would use $cast(tr3, tr1.clone());
    tr3 = tr1.clone();

    // Modifying original object
    tr1.id = 20;
    tr1.pl.data = 200;

    // The shallow copy (tr2) will share the 'pl' object with tr1, so tr2.pl.data = 200.
    // The deep clone (tr3) will have its own 'pl' object, so tr3.pl.data = 100.
    $display("tr1: id=%0d, pl.data=%0d", tr1.id, tr1.pl.data);
    $display("tr2 (shallow): id=%0d, pl.data=%0d", tr2.id, tr2.pl.data);
    $display("tr3 (clone)  : id=%0d, pl.data=%0d", tr3.id, tr3.pl.data);
  end
endmodule
