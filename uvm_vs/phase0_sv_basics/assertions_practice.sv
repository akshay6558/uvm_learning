// Phase 0: SystemVerilog Assertions Practice

module assertions_test;
  bit clk;
  bit rst_n;
  bit req;
  bit gnt;

  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  // --- IMMEDIATE ASSERTION PRACTICE ---
  // TODO 1: Create an always_comb block that asserts `req` and `gnt` are never BOTH high at the same time.
  // Use an immediate assertion.


  // --- CONCURRENT ASSERTION PRACTICE ---
  // TODO 2: Write a property `req_to_gnt_prop` that checks:
  // If `req` is asserted, `gnt` MUST be asserted exactly 2 clock cycles later.
  // Disable the check if `!rst_n` is true.


  // TODO 3: Bind the property to a concurrent assertion named `assert_req_to_gnt`


  // Test stimulus
  initial begin
    rst_n = 0;
    req = 0;
    gnt = 0;

    #15 rst_n = 1;

    // Test 1: Valid sequence (should pass concurrent assertion)
    @(posedge clk);
    req <= 1;
    @(posedge clk);
    req <= 0;
    @(posedge clk);
    gnt <= 1; // Exactly 2 cycles later
    @(posedge clk);
    gnt <= 0;

    // Test 2: Invalid sequence (should fail concurrent assertion)
    #10;
    @(posedge clk);
    req <= 1;
    @(posedge clk);
    req <= 0;
    // Missing gnt! This should trigger a failure.

    // Test 3: Invalid state (should fail immediate assertion)
    #20;
    req <= 1;
    gnt <= 1; // Both high!
    #1;

    #10 $display("Assertions Test Completed (Check simulator log for passes/fails)");
    $finish;
  end

endmodule
