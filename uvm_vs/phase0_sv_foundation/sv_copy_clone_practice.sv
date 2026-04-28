module sv_copy_clone_practice;

  // Inner class
  class config_obj;
    int max_delay;
    function new(int d);
      max_delay = d;
    endfunction
  endclass

  // Outer class
  class transaction;
    int addr;
    config_obj cfg;

    function new();
      cfg = new(5); // Default delay
    endfunction

    // TODO 1: Implement a deep copy function
    // It should return a new transaction object.
    // It must copy the 'addr' AND create a new config_obj copy.
    function transaction deep_copy();

    endfunction
  endclass

  initial begin
    transaction t1, t_shallow, t_deep;

    t1 = new();
    t1.addr = 100;

    // TODO 2: Perform a shallow copy of t1 into t_shallow using the 'new' operator


    // TODO 3: Perform a deep copy of t1 into t_deep using your deep_copy() method


    // --- Testing the copies ---
    // Modify the original nested object
    t1.cfg.max_delay = 99;

    // TODO 4: Print t_shallow.cfg.max_delay and t_deep.cfg.max_delay
    // Notice how the shallow copy's delay changed to 99, but the deep copy remained 5!

  end

endmodule
