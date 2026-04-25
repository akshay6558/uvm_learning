// Practice: SystemVerilog Copy vs Clone

class inner_config;
  int delay = 5;
endclass

class my_txn;
  int id;
  inner_config cfg;

  function new(int _id);
    id = _id;
    cfg = new(); // Instantiate inner object
  endfunction

  // TODO 1: Write a deep copy function.
  // It should take a source 'my_txn' handle as an argument.
  // It should copy 'id', instantiate a NEW 'cfg' object, and copy 'cfg.delay'.

endclass

module tb_copy;
  initial begin
    my_txn t1, t2_shallow, t3_deep;

    t1 = new(100);
    t1.cfg.delay = 10;

    // TODO 2: Perform a SHALLOW copy of t1 into t2_shallow using the 'new' operator.


    // TODO 3: Perform a DEEP copy of t1 into t3_deep.
    // First, allocate memory for t3_deep using 'new'.
    // Then, call the copy function you wrote in TODO 1.


    // --- Verification ---
    // Change the inner object of t1
    t1.cfg.delay = 99;

    // Print values
    $display("t1 delay: %0d", t1.cfg.delay);
    $display("t2_shallow delay: %0d (Notice how it changed!)", t2_shallow.cfg.delay);
    $display("t3_deep delay: %0d (Notice how it remained independent)", t3_deep.cfg.delay);
  end
endmodule
