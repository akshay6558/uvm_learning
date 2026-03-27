// Phase 3: Copy/Clone Solution
// Goal: Implement a deep copy method and observe the difference from shallow copying.

module practice_copy_clone;

  // Sub-object
  class axi_config;
    int burst_len = 4;
  endclass

  // Main object
  class axi_transaction;
    int data = 100;
    axi_config cfg;

    function new();
      cfg = new();
    endfunction

    // --------------------------------------------------------------------
    // TODO 1: Implement a Deep Copy Method
    // - Name the method 'copy'
    // - It should take one argument: an 'axi_transaction' handle named 'rhs'
    // - Copy the 'data' property from 'rhs' to 'this.data'
    // - Perform a shallow copy of 'rhs.cfg' to 'this.cfg' using `new`
    // --------------------------------------------------------------------
    function void copy(axi_transaction rhs);
      this.data = rhs.data;
      this.cfg = new rhs.cfg; // Creates a NEW config object based on the old one
    endfunction

  endclass

  initial begin
    axi_transaction t1, t2_shallow, t3_deep;

    // Initialize original transaction
    t1 = new();
    t1.data = 55;
    t1.cfg.burst_len = 8;

    // --------------------------------------------------------------------
    // TODO 2: Perform a Shallow Copy
    // - Use the built-in shallow copy syntax to copy 't1' into 't2_shallow'
    // --------------------------------------------------------------------
    t2_shallow = new t1;

    // --------------------------------------------------------------------
    // TODO 3: Perform a Deep Copy
    // - Create a new object for 't3_deep'
    // - Call your custom 'copy' method on 't3_deep', passing 't1' as the source
    // --------------------------------------------------------------------
    t3_deep = new();
    t3_deep.copy(t1);

    // --------------------------------------------------------------------
    // Testing the copies (Do not modify)
    // --------------------------------------------------------------------
    $display("--- Initial State ---");
    $display("t1: data=%0d, burst=%0d", t1.data, t1.cfg.burst_len);
    $display("t2: data=%0d, burst=%0d", t2_shallow.data, t2_shallow.cfg.burst_len);
    $display("t3: data=%0d, burst=%0d", t3_deep.data, t3_deep.cfg.burst_len);

    $display("\n--- Changing t2_shallow (Sub-object) ---");
    t2_shallow.cfg.burst_len = 99;
    $display("t1: data=%0d, burst=%0d", t1.data, t1.cfg.burst_len); // Expected: burst=99 (Oops!)

    $display("\n--- Changing t3_deep (Sub-object) ---");
    t3_deep.cfg.burst_len = 77;
    $display("t1: data=%0d, burst=%0d", t1.data, t1.cfg.burst_len); // Expected: burst=99 (Independent!)

  end
endmodule
