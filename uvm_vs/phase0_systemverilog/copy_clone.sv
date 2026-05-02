// Practice: Shallow vs Deep Copy & Clone
// Follow the TODOs to complete the implementation.

class payload;
  rand int data;
endclass

class transaction;
  rand int id;
  payload pl;

  function new();
    pl = new();
  endfunction

  // TODO 1: Implement a custom deep copy function named 'copy'
  // that takes a transaction handle as an argument.
  // ...

  // TODO 2: Implement a virtual 'clone' function that allocates a new
  // transaction, uses the 'copy' function, and returns the new handle.
  // ...
endclass

module test_copy_clone;
  initial begin
    transaction tr1, tr2, tr3;

    tr1 = new();
    tr1.id = 10;
    tr1.pl.data = 100;

    // TODO 3: Perform a shallow copy of tr1 into tr2
    // ...

    // TODO 4: Perform a deep clone of tr1 into tr3 using the clone() method
    // (Hint: Remember to cast the returned base handle to the specific class type)
    // ...

    // Modifying original object to observe effects on copies
    tr1.id = 20;
    tr1.pl.data = 200;

    // Display the results. Observe how tr2.pl.data vs tr3.pl.data behave.
    $display("tr1: id=%0d, pl.data=%0d", tr1.id, tr1.pl.data);
    if (tr2 != null) $display("tr2 (shallow): id=%0d, pl.data=%0d", tr2.id, tr2.pl.data);
    if (tr3 != null) $display("tr3 (clone)  : id=%0d, pl.data=%0d", tr3.id, tr3.pl.data);
  end
endmodule
