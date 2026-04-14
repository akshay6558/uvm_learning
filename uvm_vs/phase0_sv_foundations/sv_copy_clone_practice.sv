// Practice: SystemVerilog Copy vs Clone
// Objective: Implement a deep copy function.

class header;
  int id;
endclass

class transaction;
  int data;
  header hdr;

  function new();
    hdr = new();
  endfunction

  // TODO 1: Implement a custom 'copy' function that performs a DEEP copy.
  // It should take a 'transaction' handle named 'rhs' as an argument.
  // Make sure to copy both the 'data' and the inner 'hdr.id'.

endclass

module test_copy;
  initial begin
    transaction t1, t2, t3;

    // Initialize t1
    t1 = new();
    t1.data = 100;
    t1.hdr.id = 5;

    // TODO 2: Perform a SHALLOW copy of t1 to t2
    // (Hint: use 'new' operator with t1)


    // TODO 3: Perform a DEEP copy of t1 to t3
    // (Hint: create t3, then call your custom copy method)


    // Modify the original object
    t1.data = 999;
    t1.hdr.id = 10;

    // TODO 4: Add $display statements to print t2.hdr.id and t3.hdr.id
    // Observe: t2.hdr.id should be 10 (shallow copy - shared inner object)
    // Observe: t3.hdr.id should be 5 (deep copy - separate inner object)

  end
endmodule
