// Phase 0: SystemVerilog Assertions Solution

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
  always_comb begin
    // Checking that `req` and `gnt` are never BOTH high at the same time.
    assert_mutex: assert (!(req && gnt)) else
      $error("Immediate Assertion FAILED: req and gnt are both high at the same time!");
  end

  // --- CONCURRENT ASSERTION PRACTICE ---
  // Property: If `req` is asserted, `gnt` MUST be asserted exactly 2 clock cycles later.
  property req_to_gnt_prop;
    @(posedge clk) disable iff (!rst_n)
    req |=> ##1 gnt; // `|=>` implies the next cycle, `##1` adds one more cycle (total 2 cycles delay)
  endproperty

  // Binding the property to a concurrent assertion
  assert_req_to_gnt: assert property (req_to_gnt_prop) else
    $error("Concurrent Assertion FAILED: `gnt` did not arrive exactly 2 cycles after `req`.");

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
