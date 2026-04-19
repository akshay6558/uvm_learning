// -------------------------------------------------------------------------
// Phase 0: SystemVerilog Assertions and Coverage Practice
// -------------------------------------------------------------------------

module sv_assert_cov_practice;

  bit clk;
  bit req;
  bit ack;
  bit [7:0] data;

  // Clock generation
  always #5 clk = ~clk;

  // -----------------------------------------------------------------------
  // TODO 1: Concurrent Assertion
  // Write a property named 'req_ack_prop' that checks:
  // If 'req' goes high, 'ack' must go high exactly 2 cycles later.
  // Then assert this property.
  // -----------------------------------------------------------------------

  // // Write your property and assert here

  // -----------------------------------------------------------------------
  // TODO 2: Covergroup
  // Write a covergroup named 'cg_bus' triggered on positive edge of clk.
  // - Add a coverpoint for 'req' (checking 0 and 1)
  // - Add a coverpoint for 'data' with three bins:
  //   - 'low': 0 to 85
  //   - 'mid': 86 to 170
  //   - 'high': 171 to 255
  // -----------------------------------------------------------------------

  // // Write your covergroup here
  // // Remember to instantiate it!

  initial begin
    // Basic stimulus to test compilation
    clk = 0; req = 0; ack = 0; data = 0;
    #10 req = 1; data = 50;
    #10 req = 0;
    #10 ack = 1; data = 150;
    #10 ack = 0; data = 200;
    #20 $finish;
  end

endmodule
